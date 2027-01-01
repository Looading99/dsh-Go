import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:dsh_remote/dsh_remote.dart' show GatewayException, GatewaySession, RemoteDshClient;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import '../remote/computer/computer_link.dart';
import '../remote/computer/computer_road.dart';
import '../remote/computer/unified_computer_link.dart';
import '../remote/direct/direct_link.dart';
import '../remote/link_status.dart';
import '../remote/network_watch.dart';
import '../remote/relay/relay_backend.dart';
import '../remote/ssh/isolated_ssh_transport.dart';
import '../remote/ssh/ssh_directory_browser.dart';
import '../remote/ssh/ssh_link.dart';
import '../remote/ssh/ssh_terminal_backend.dart';
import '../remote/ssh/ssh_transport.dart';
import 'terminal_state.dart' show TerminalBackend;
import 'agent_host_state.dart';
import 'computers_state.dart';
import 'direct_hosts_state.dart';
import 'hosts_state.dart';
import 'settings_state.dart';
import 'ssh_retention.dart';
import 'unified_hosts.dart';

/// A connected DSH host: an SSH host, a relay device or a paired computer.
class HostConnection {
  const HostConnection({
    required this.client,
    this._label,
    required this.isLocal,
    this.kind = HostKind.local,
    this.hostId,
    this.name,
    this.workingDirectory,
    this.hasDsh = true,
    this.sshDirectoryBrowser,
    this.sshTerminalBackend,
  });

  final DshClient client;

  /// False for a computer that has agents but no DSH: [client] then reaches its agents alone, and
  /// what needs DSH (conversations, files) says so.
  final bool hasDsh;

  /// Fallback directory browser over SSH for agents-only SSH hosts (`hasDsh == false`).
  final SshDirectoryBrowser? sshDirectoryBrowser;

  /// Fallback PTY terminal backend over SSH for agents-only SSH hosts (`hasDsh == false`).
  final TerminalBackend? sshTerminalBackend;

  bool get canBrowseDirectories => hasDsh ? client.canBrowseDirectories : sshDirectoryBrowser != null;

  bool get canCreateDirectories => hasDsh ? client.canCreateDirectories : sshDirectoryBrowser != null;

  bool get canOpenSshTerminal => !hasDsh && sshTerminalBackend != null;

  Future<DirectoryLevel> browseDirectory([String? path]) =>
      hasDsh ? client.browseDirectory(path) : sshDirectoryBrowser!.list(path);

  Future<String> createDirectory(String parent, String name) =>
      hasDsh ? client.createDirectory(parent, name) : sshDirectoryBrowser!.createDirectory(parent, name);

  /// A fixed label (tests); null builds it from [kind] and [name].
  final String? _label;

  /// The host's own name (SSH / relay); null for 本机 or when not known.
  final String? name;

  /// Shown in the chat header: "本机", "电脑 · SSH", "家里的 Mac · 远程".
  /// Built on read, so it follows a language switch on a live connection.
  String get label => _label ?? hostLabel(kind, name);
  final bool isLocal;
  final HostKind kind;
  final String? hostId;

  /// This computer's own host on the desktop app (`HostRef.thisComputer`).
  bool get isThisComputer => kind == HostKind.computer && hostId == HostRef.thisComputer.id;

  /// On-device engine: the phone's local runtime, or this computer's own host.
  bool get isThisDevice => isLocal || isThisComputer;

  /// Default cwd for new sessions on a remote host (absolute, `~` resolved);
  /// null lets the remote DSH pick.
  final String? workingDirectory;
}

// ── Remote links ─────────────────────────────────────────────────────────────

/// Network changes and app resumes; remote links re-check on each.
final networkKicksProvider = Provider<Stream<void>>((ref) => networkKicks());

/// Opens SSH connections (dartssh2); tests swap in a fake server.
final sshTransportFactoryProvider = Provider<SshTransportFactory>((ref) => IsolatedSshTransport.connect);

/// Builds the link for one remote host. Overridable so tests can inject fake
/// transports.
typedef SshLinkFactory = SshHostLink Function(Ref ref, SshHostConfig config);

final sshLinkFactoryProvider = Provider<SshLinkFactory>(
  (ref) => (ref, config) {
    final hosts = ref.read(hostsProvider.notifier);
    return SshHostLink(
      config: config,
      loadSecrets: () => hosts.connectionSecrets(config),
      pinHostKey: (key) => hosts.pinHostKey(config, key),
      transportFactory: ref.read(sshTransportFactoryProvider),
      // No prompt here: a host becomes active only after its key was
      // confirmed in the UI (test connection / host sheet), so an unknown key
      // at this point fails closed.
      kicks: ref.read(networkKicksProvider),
    );
  },
);

/// Where the app reaches this computer's own host (desktop; its app overrides it).
final thisHostPlaceProvider = Provider<Future<AgentHostPlace> Function()?>((ref) => null);

/// Direct connection to this computer's own agent host (desktop only), so external agent
/// scanning and installs do not wait for `dsh web` to boot.
final thisHostAgentsConnectionProvider = Provider<HostConnection?>((ref) => null);

/// The way to a computer: its loopback for this one, its gateway for a paired one; null for one
/// that is not known.
final computerRoadProvider = Provider.autoDispose.family<ComputerRoad?, HostRef>((ref, host) {
  ComputerRoad? road;
  if (host.isThisComputer) {
    final place = ref.watch(thisHostPlaceProvider);
    if (place != null) road = LoopbackRoad(place);
  } else {
    final (key, _) = ref.watch(computersProvider.select((s) => (s.byId(host.id)?.key, s.relayRevision(host.id))));
    if (key != null) {
      final computers = ref.read(computersProvider.notifier);
      road = GatewayRoad(
        () {
          final computer = ref.read(computersProvider).byId(host.id);
          if (computer == null) throw const GatewayException('unknown');
          return computers.dial(computer);
        },
        upgradeToP2p: (relaySession) {
          if (!ref.mounted) return Future<GatewaySession?>.value(null);
          final computer = ref.read(computersProvider).byId(host.id);
          if (computer == null) return Future<GatewaySession?>.value(null);
          return computers.upgradeToP2p(computer, relaySession);
        },
      );
    }
  }
  return road;
});

/// The live link to a remote host; null for 本机 or an unknown host. Kept while
/// something watches it (the active connection, a status row); closed after.
final hostLinkProvider = Provider.autoDispose.family<HostLink?, HostRef>((ref, host) {
  switch (host.kind) {
    case HostKind.local:
      return null;
    case HostKind.direct:
      final config = ref.watch(directHostProvider(host.id));
      if (config == null) return null;
      final hosts = ref.read(directHostsProvider.notifier);
      final link = DirectHostLink(() => hosts.connect(config), kicks: ref.read(networkKicksProvider));
      ref.onDispose(() => unawaited(link.close()));
      return link;
    case HostKind.ssh:
      // Reconnect only for changes that matter to the session (not a rename
      // or a freshly pinned key).
      final key = ref.watch(hostsProvider.select((s) => s.sshById(host.id)?.connectionKey));
      if (key == null || ref.watch(sshStoppedProvider(host.id)) != null) return null;
      final config = ref.read(hostsProvider).sshById(host.id)!;
      final link = ref.read(sshLinkFactoryProvider)(ref, config);
      observeSshSession(ref, host.id, link);
      // Renames, cwd and re-pinned keys apply in place.
      ref.listen(hostsProvider.select((s) => s.sshById(host.id)), (_, next) {
        if (next != null && next.connectionKey == link.config.connectionKey) link.updateConfig(next);
      });
      ref.onDispose(() => unawaited(link.close()));
      return link;
    case HostKind.computer:
      final road = ref.watch(computerRoadProvider(host));
      if (road == null) return null;
      if (host.isThisComputer) {
        final link = ComputerLink(
          road: road,
          name: ref.read(hostNameProvider(host)) ?? '',
          kicks: ref.read(networkKicksProvider),
        );
        void maybeStartDsh() {
          if (link.status.isConnected && !link.hasDsh && link.dshStartSkipped) {
            unawaited(link.useDsh().catchError((_) {}));
          }
        }

        final dshStartSub = link.statuses.listen((status) {
          if (status.isConnected) maybeStartDsh();
        });
          ref.onDispose(() {
          unawaited(dshStartSub.cancel());
          unawaited(link.close());
        });
        return link;
      }
      final computerKey = ref.read(computersProvider).byId(host.id)?.key ?? '';
      final primary = ComputerLink(
        road: road,
        name: ref.read(hostNameProvider(host)) ?? '',
        retryFirstOpen: false,
        backoff: Backoff(maxAttempts: 1),
      );
      final link = UnifiedComputerLink(
        primary: primary,
        computerKey: computerKey,
        resolveFallback: () async {
          if (!ref.mounted) return null;
          final computer = ref.read(computersProvider).byId(host.id);
          if (computer == null) return null;
          final backend = ref.read(relayBackendProvider);
          if (!backend.available) return null;
          final RelayAccountState account;
          if (ref.read(relayAccountProvider).value case final loaded?) {
            account = loaded;
          } else {
            account = await ref
                .read(relayAccountProvider.future)
                .timeout(const Duration(seconds: 5), onTimeout: () => const RelayAccountState())
                .catchError((Object _) => const RelayAccountState());
          }
          if (!ref.mounted || !account.signedIn) return null;
          final cached = matchingRelayHost(computer, account.hosts);
          if (cached != null && cached.online && cached.trust != RelayTrust.keyChanged) {
            return (backend: backend, host: cached);
          }
          try {
            final fresh = matchingRelayHost(computer, await backend.listHosts(refresh: true));
            if (fresh != null && fresh.online) return (backend: backend, host: fresh);
          } catch (_) {}
          if (cached != null && cached.online) return (backend: backend, host: cached);
          return null;
        },
        kicks: ref.read(networkKicksProvider),
      );
      ref.onDispose(() => unawaited(link.close()));
      return link;
    case HostKind.relay:
      final backend = ref.watch(relayBackendProvider);
      final link = RelayHostLink(
        backend: backend,
        hostId: host.id,
        // Fresh presence straight from the server (the account list on the
        // remote page refreshes on its own).
        resolveHost: () => backend.resolveHost(host.id),
        kicks: ref.read(networkKicksProvider),
      );
      final statuses = link.statuses.listen((status) {
        if (status.phase == HostLinkPhase.failed && status.error?.kind == HostLinkErrorKind.notLoggedIn) {
          unawaited(ref.read(relayAccountProvider.notifier).recheck());
        }
      });
      ref.onDispose(() {
        unawaited(statuses.cancel());
        unawaited(link.close());
      });
      return link;
  }
});

/// Status of a host's link for the UI (idle for 本机).
final hostLinkStatusProvider = StreamProvider.autoDispose.family<HostLinkStatus, HostRef>((ref, host) {
  final link = ref.watch(hostLinkProvider(host));
  if (link == null) {
    final stopped = host.kind == HostKind.ssh ? ref.watch(sshStoppedProvider(host.id)) : null;
    return Stream.value(stopped ?? HostLinkStatus.idle);
  }
  return Stream.multi((controller) {
    // Subscribe before sampling so a broadcast cannot slip between them.
    // Deliver asynchronously: opening a link can emit during another provider's build.
    final sub = link.statuses.listen(controller.add, onError: controller.addError, onDone: controller.close);
    controller.add(link.status);
    controller.onCancel = sub.cancel;
  });
});

final _aliasPreferences = FutureProvider((ref) => SharedPreferences.getInstance());

/// Local display preference only. A self-hosted server's label omits its port.
final relayHostAliasProvider = Provider.autoDispose
    .family<({String key, String? name, Future<bool> Function(String) save})?, String>((ref, id) {
      final account = ref.watch(relayAccountProvider);
      final user = account.value?.user;
      if (account.isLoading || user == null || account.value?.hostById(id) == null) return null;
      final server = ref.watch(relayServerProvider) ?? account.value!.server;
      final key = 'remote_alias.${jsonEncode([server, user.id, id])}';
      final prefs = ref.watch(_aliasPreferences).value;
      if (prefs == null) return null;
      Future<bool> save(String value) async {
        final name = value.trim();
        final ok = name.isEmpty ? await prefs.remove(key) : await prefs.setString(key, name);
        if (ok && ref.mounted) ref.invalidateSelf();
        return ok;
      }

      return (key: key, name: prefs.getString(key), save: save);
    });

/// Display names may include a local nickname. Connections keep the host's own name.
final hostNameProvider = Provider.autoDispose.family<String?, HostRef>((ref, host) {
  if (host.kind == HostKind.relay) {
    final alias = ref.watch(relayHostAliasProvider(host.id))?.name;
    if (alias != null) return alias;
  }
  return ref.watch(_connectionNameProvider(host));
});

final _connectionNameProvider = Provider.autoDispose.family<String?, HostRef>((ref, host) {
  return switch (host.kind) {
    HostKind.local => appL10n.commonThisPhone,
    HostKind.direct => ref.watch(directHostProvider(host.id))?.name,
    HostKind.ssh => ref.watch(hostsProvider.select((s) => s.sshById(host.id)?.name)),
    HostKind.relay => ref.watch(relayAccountProvider.select((a) => a.value?.hostById(host.id)?.name)) ?? host.name,
    HostKind.computer =>
      host.isThisComputer
          ? appL10n.computerThisComputer
          : ref.watch(computersProvider.select((s) => s.byId(host.id)?.name)),
  };
});

/// Wake passive consumers when another screen connects a remote host. Checking
/// `ref.exists` alone cannot notify them, and watching the family would dial it.
final remoteConnectionOpenedProvider = Provider.autoDispose<Object>((ref) => Object());

/// Connection to a remote host, following its link through reconnects.
class RemoteConnectionController extends AsyncNotifier<HostConnection?> {
  RemoteConnectionController(this.host);

  final HostRef host;

  @override
  FutureOr<HostConnection?> build() {
    final link = ref.watch(hostLinkProvider(host));
    // A loading future retains the previous client until the next microtask.
    // Publish disconnection immediately so a send cannot use a retired link.
    return link == null ? null : _open(ref, link);
  }

  Future<HostConnection?> _open(Ref r, HostLink link) async {
    var name = link is RelayHostLink ? null : r.read(_connectionNameProvider(host));

    final sshDirectoryBrowser = link is SshHostLink ? SshDirectoryBrowser(() => link.transport) : null;
    final sshTerminalBackend = link is SshHostLink
        ? SshTerminalBackend(
            () async {
              final transport = await link.transport;
              if (transport is SshShellTransport) return transport as SshShellTransport;
              throw const DshTransportException('SSH transport does not support interactive shells');
            },
            reconnected: link.statuses.where((s) => s.isConnected).map((_) {}),
            defaultCwd: () => link.resolvedWorkingDirectory,
          )
        : null;
    if (sshTerminalBackend != null) {
      r.onDispose(sshTerminalBackend.dispose);
    }

    HostConnection wrap(DshClient client) {
      final hasDsh = switch (link) {
        UnifiedComputerLink() => link.hasDsh,
        ComputerLink() => link.hasDsh,
        SshHostLink() => link.hasDsh,
        _ when host.kind == HostKind.relay => client.remoteCarrier?.hasDsh ?? true,
        _ => true,
      };
      return HostConnection(
        client: link is SshHostLink ? (client..agentHost = r.read(agentHostProvider(host).notifier).connect) : client,
        name: name ?? (link is RelayHostLink ? link.resolvedName ?? host.name : null),
        isLocal: false,
        kind: host.kind,
        hostId: host.id,
        workingDirectory: link is SshHostLink ? link.resolvedWorkingDirectory : null,
        hasDsh: hasDsh,
        sshDirectoryBrowser: hasDsh ? null : sshDirectoryBrowser,
        sshTerminalBackend: hasDsh ? null : sshTerminalBackend,
      );
    }

    Future<void> pushKey(DshClient client, String key) async {
      try {
        await client.setProviderKey(key);
      } catch (_) {
        // Rejected when the launch environment already provides the key; harmless.
      }
    }

    if (host.isThisComputer) {
      // Keep this computer's DSH credential store in sync with the API key saved
      // in the app, matching LocalConnectionController without touching remote hosts.
      r.listen(settingsProvider.select((s) => s.apiKey), (prev, next) {
        if (next == prev || state.hasError) return;
        final current = state.value;
        if (current == null || !current.hasDsh) return;
        if (next.isNotEmpty) {
          unawaited(pushKey(current.client, next));
        } else if (prev != null && prev.isNotEmpty) {
          unawaited(current.client.clearProviderKey().catchError((_) {}));
        }
      });
    }

    void rename(String? next) {
      name = next;
      // A label change keeps the current client; it must not revive a previous one.
      if (!state.isLoading && !state.hasError) {
        if (state.value case final connection?) state = AsyncData(wrap(connection.client));
      }
    }

    if (link is RelayHostLink) {
      // The selected descriptor already has the name. Follow later renames
      // without starting a full account listing just to label this connection.
      String? labelOwner;
      r.listen(relayAccountProvider, (before, account) {
        final directory = account.asData?.value;
        if (directory == null || directory.refreshing || directory.hostsFailed) return;
        if (directory.server != link.backend.serverLabel) return;
        labelOwner ??= before?.value?.user?.id ?? directory.user?.id;
        if (labelOwner == null || directory.user?.id != labelOwner) return;
        // The target must have resolved first. A later directory read can
        // finish before the handshake, when rename only records the new label.
        final resolved = link.resolvedName;
        final label = directory.hostById(host.id)?.name;
        if (resolved != null && label != null && label != (name ?? resolved)) rename(label);
      }, weak: true);
    } else {
      r.listen(_connectionNameProvider(host), (_, next) => rename(next));
    }

    if (link is SshHostLink) {
      if (r.isReload) {
        // Riverpod can refresh this dependency just before a host switch
        // drops its last observer. Finish that refresh before dialing a new address.
        await Future<void>.value();
        if (!r.mounted) return null;
      }
      r.listen(hostsProvider.select((s) => s.sshById(host.id)), (previous, next) {
        if (next == null || next.connectionKey != link.config.connectionKey) return;
        // hostLinkProvider does this too; doing it here first keeps wrap() current.
        link.updateConfig(next);
        if (next.workingDirectory != previous?.workingDirectory) {
          if (link.currentClient case final client?) state = AsyncData(wrap(client));
        }
        // A reset and re-pinned key: connect again instead of staying failed.
        if (next.hostKeyFingerprint != previous?.hostKeyFingerprint &&
            (state.hasError || link.status.phase == HostLinkPhase.failed)) {
          r.invalidateSelf();
        }
      });
    }
    final clients = link.clients.listen((client) {
      final connection = wrap(client);
      state = AsyncData(connection);
      r.invalidate(remoteConnectionOpenedProvider);
      if (host.isThisComputer && connection.hasDsh) {
        final apiKey = r.read(settingsProvider).apiKey;
        if (apiKey.isNotEmpty) unawaited(pushKey(client, apiKey));
      }
    });
    // Agents on a computer have a host of their own, as long as this connection is kept.
    if (link is SshHostLink) {
      r.listen(agentHostProvider(host), (_, _) {});
      link.hasRunningAgentHost = r.read(agentHostProvider(host).notifier).attachRunning;
      r.onDispose(() => link.hasRunningAgentHost = null);
    }
    // After a failed first open, the link may still come back on its own
    // (network kick, "重试"): pick the client up then.
    final statuses = link.statuses.listen((s) {
      if (s.isConnected && state.hasError && !state.isLoading) r.invalidateSelf();
    });
    r.onDispose(() {
      unawaited(clients.cancel());
      unawaited(statuses.cancel());
    });
    final client = await link.open();
    if (!r.mounted) return null;
    final connection = wrap(client);
    r.invalidate(remoteConnectionOpenedProvider);
    if (host.isThisComputer && connection.hasDsh) {
      final apiKey = r.read(settingsProvider).apiKey;
      if (apiKey.isNotEmpty) {
        await pushKey(connection.client, apiKey);
        if (!r.mounted) return null;
      }
    }
    return connection;
  }

  /// Gives up any backoff and connects again now.
  void retry() {
    if (host.kind == HostKind.direct && ref.read(directHostsProvider).hasError) {
      ref.invalidate(directHostsProvider);
      return;
    }
    if (host.kind == HostKind.ssh && !ref.read(hostsProvider).loaded) {
      // Loading the config makes the current observer build the matching link.
      unawaited(ref.read(hostsProvider.notifier).ready);
      return;
    }
    final link = ref.read(hostLinkProvider(host));
    if (link == null) {
      if (host.kind == HostKind.ssh && ref.read(sshStoppedProvider(host.id))?.canRetry == true) {
        ref.invalidate(sshStoppedProvider(host.id));
      }
      return;
    }
    final phase = link.status.phase;
    // A manual retry during a stalled Remote handshake has no backoff to
    // skip. Rebuild just this Host, including Gateway selection on a paired
    // computer. The mux can already be ready ahead of the UI's status event.
    if (phase == HostLinkPhase.reconnecting &&
        (link is RelayHostLink || link is UnifiedComputerLink && link.usingFallback)) {
      if (ref.read(activeHostProvider) != host) return;
      final mux = state.asData?.value?.client.mux;
      // The first carrier can be reconnecting before open() has returned
      // a client. A scheduled link-level backoff still has a wait to skip.
      final opening = state.isLoading && state.value == null && link.status.nextRetryAt == null;
      if (opening || mux != null && mux.state == DshConnectionState.reconnecting && !mux.waitingToRetry) {
        // A paired link closes its GatewayRoad on disposal. Create both anew.
        if (link is UnifiedComputerLink) {
          ref.invalidate(computerRoadProvider(host));
        } else {
          ref.invalidate(hostLinkProvider(host));
        }
        return;
      }
    }
    // A link still retrying on its own just skips its wait.
    if (phase != HostLinkPhase.reconnecting && (phase == HostLinkPhase.failed || state.hasError)) {
      ref.invalidateSelf();
    } else {
      link.retry();
    }
  }
}

final remoteConnectionProvider = AsyncNotifierProvider.autoDispose
    .family<RemoteConnectionController, HostConnection?, HostRef>(RemoteConnectionController.new);

/// Passive observations of the active connection. Exported values contain
/// enum names, booleans and numbers, never host identifiers or raw errors.
/// Reading a snapshot does not observe or rebuild any connection provider.
class ConnectionDiagnostics {
  static const _unobserved = <String, Object?>{'host': 'not_observed', 'state': 'not_observed'};
  static const _historyLimit = 40;
  Map<String, Object?> _value = _unobserved;
  final _changes = StreamController<void>.broadcast();
  final _history = Queue<Map<String, Object?>>();
  final _historyClock = Stopwatch();
  HostRef? _historyHost;
  HostLink? _historyLink;
  Object? _historyOwner;
  Object? _lastEvent;
  StreamSubscription<HostLinkStatus>? _linkSubscription;
  ProviderSubscription<HostRef>? _hostSubscription;
  Map<String, Object?>? _activeRemoteValue;
  int _sequence = 0;
  int _dropped = 0;

  Map<String, Object?> get snapshot => Map.unmodifiable(_value);

  /// Passive notifications from connections already observed by their normal
  /// callers. Subscribing never creates or retries a connection.
  Stream<void> get changes => _changes.stream;

  void _changed() {
    if (!_changes.isClosed) _changes.add(null);
  }

  void dispose() {
    _value = _unobserved;
    _releaseHistory();
    _hostSubscription?.close();
    _hostSubscription = null;
    unawaited(_changes.close());
  }

  void _releaseHistory() {
    _historyOwner = null;
    _historyHost = null;
    _historyLink = null;
    _activeRemoteValue = null;
    final subscription = _linkSubscription;
    _linkSubscription = null;
    if (subscription != null) unawaited(subscription.cancel());
    _history.clear();
    _historyClock
      ..stop()
      ..reset();
    _lastEvent = null;
    _sequence = 0;
    _dropped = 0;
  }

  static Map<String, Object?> _errorFields(HostLinkError error) => {
    'errorKind': error.kind.name,
    'retryable': error.retryable,
    'reasonCode': ?error.diagnosticCode?.name,
    'closeCode': ?error.closeCode,
  };

  void _observe(Ref ref, HostRef host, AsyncValue<HostConnection?> connection) {
    // Install only from a normal observation, after activeHost is already in
    // use. Keep ownership changes visible across coalesced rebuilds and gaps;
    // reading a diagnostics snapshot alone never installs this listener.
    _hostSubscription ??= ref.container.listen(activeHostProvider, (previous, next) {
      if (previous == next) return;
      _releaseHistory();
      _value = _unobserved;
      _changed();
    });
    final error = connection.error;
    final value = <String, Object?>{
      'host': host.kind.name,
      'state': switch (connection) {
        AsyncData(:final value) => value == null ? 'disconnected' : 'connected',
        AsyncError() => 'failed',
        _ => 'connecting',
      },
      'observedAtEpochMs': DateTime.now().millisecondsSinceEpoch,
      if (error is HostLinkError) ..._errorFields(error),
    };
    _value = value;
    _changed();
    ref.onDispose(() {
      if (!identical(_value, value)) return;
      _value = _unobserved;
      if (identical(_activeRemoteValue, value)) _activeRemoteValue = null;
      _changed();
    });
    if (host.isLocal) {
      _releaseHistory();
      return;
    }

    // Called only by the normal active-connection flow, never by export.
    // Follow link identity even when its connection stays AsyncLoading.
    final link = ref.watch(hostLinkProvider(host));
    if (link == null) {
      _releaseHistory();
      return;
    }
    if (_historyHost != host || !identical(_historyLink, link)) {
      _releaseHistory();
      final owner = Object();
      _historyOwner = owner;
      _historyHost = host;
      _historyLink = link;
      _historyClock.start();
      // Keep this already-open source's done notification across provider
      // rebuilds. While unobserved, data is ignored and no history is exported.
      _linkSubscription = link.statuses.listen(
        (status) {
          if (identical(_historyOwner, owner)) _record(status);
        },
        onDone: () {
          if (!identical(_historyOwner, owner)) return;
          _releaseHistory();
          _value = _unobserved;
          _changed();
        },
      );
    }
    _activeRemoteValue = value;
    _record(link.status);
  }

  void _record(HostLinkStatus status) {
    final value = _activeRemoteValue;
    if (value == null || !identical(_value, value)) return;
    final at = DateTime.now().millisecondsSinceEpoch;
    value['observedAtEpochMs'] = at;
    final direct = status.network?.directTiming;
    final timing = direct == null ? null : Map<String, int>.unmodifiable(direct.toJson());
    value['link'] = Map<String, Object?>.unmodifiable({
      'phase': status.phase.name,
      if (status.step != null) 'step': status.step!.name,
      'attempt': status.attempt,
      if (status.path case final path?) 'transport': path.name,
      if (status.network case final network?) ...{
        if (network.connectDuration case final duration?) 'connectDurationMs': duration.inMilliseconds,
        if (network.roundTripTime case final duration?) 'roundTripTimeMs': duration.inMilliseconds,
        'fallbackReason': ?network.safeFallbackReason,
        'directTiming': ?timing,
        if (network.localIpVersion case final version?) 'localIpVersion': version.name,
        if (network.remoteIpVersion case final version?) 'remoteIpVersion': version.name,
        if (network.iceProtocol case final protocol?) 'iceProtocol': protocol.name,
      },
      if (status.error case final error?) ..._errorFields(error),
    });
    // Measurements such as RTT can refresh the current snapshot without
    // evicting the transition that explains the last failure.
    final signature = (
      status.phase,
      status.step,
      status.attempt,
      status.path,
      status.network?.safeFallbackReason,
      status.error?.kind,
      status.error?.retryable,
      status.error?.diagnosticCode,
      status.error?.closeCode,
    );
    if (_lastEvent != signature) {
      _lastEvent = signature;
      if (_history.length == _historyLimit) {
        _history.removeFirst();
        _dropped++;
      }
      _history.add(
        Map<String, Object?>.unmodifiable({
          'sequence': ++_sequence,
          'observedAtEpochMs': at,
          'elapsedMs': _historyClock.elapsedMilliseconds,
          'phase': status.phase.name,
          if (status.step case final step?) 'step': step.name,
          'attempt': status.attempt,
          if (status.path case final path?) 'transport': path.name,
          'fallbackReason': ?status.network?.safeFallbackReason,
          'directTiming': ?timing,
          if (status.error case final error?) ..._errorFields(error),
        }),
      );
    }
    value['history'] = Map<String, Object?>.unmodifiable({
      'events': List<Map<String, Object?>>.unmodifiable(_history),
      'dropped': _dropped,
    });
    _changed();
  }
}

final connectionDiagnosticsProvider = Provider((ref) {
  final diagnostics = ConnectionDiagnostics();
  ref.onDispose(diagnostics.dispose);
  return diagnostics;
});

/// The host the chat UI talks to: the one picked in the host switcher.
///
/// `AsyncData(null)` while not connected, loading while connecting, the
/// [HostConnection] once ready.
final activeConnectionProvider = Provider<AsyncValue<HostConnection?>>((ref) {
  final host = ref.watch(activeHostProvider);
  final connection = _connectionForHost(ref, host);
  ref.read(connectionDiagnosticsProvider)._observe(ref, host, connection);
  // Rebuilds can retain the previous value after its client has been disposed.
  return connection;
});

/// Passively follows [activeConnectionProvider] without cold-booting `dsh web`
/// on pure agent-host desktop sessions (`HostRef.thisComputer` with an external
/// agent selected). Automatically refreshes once `dsh web` starts
/// (`dshPresenceProvider`) or another caller opens [activeConnectionProvider].
final passiveActiveConnectionProvider = Provider<HostConnection?>((ref) {
  return ref.watch(activeConnectionProvider.select((c) => c.value));
});

AsyncValue<HostConnection?> _connectionForHost(Ref ref, HostRef host) {
  // The app has no on-device engine: the local placeholder is never connected.
  if (host.kind == HostKind.local) return const AsyncData(null);
  // Normal removal selects the default host. A stale notification or shortcut
  // can still select a deleted id. Its session never belongs to this device.
  AsyncValue<HostConnection?> missingHost() =>
      AsyncError(HostLinkError(HostLinkErrorKind.unavailable, appL10n.remoteErrHostNotFound), StackTrace.current);
  switch (host.kind) {
    case HostKind.ssh:
      final known = ref.watch(hostsProvider.select((s) => !s.loaded || s.sshById(host.id) != null));
      if (!known) return missingHost();
      final loaded = ref.watch(hostsProvider.select((s) => s.loaded));
      if (!loaded) return ref.watch(hostsProvider.select((s) => s.readError)) ?? const AsyncLoading();
      return ref.watch(remoteConnectionProvider(host));
    case HostKind.direct:
      final hosts = ref.watch(directHostsProvider);
      if (hosts.hasError) return AsyncError(hosts.error!, hosts.stackTrace!);
      if (!hosts.hasValue) return const AsyncLoading();
      if (ref.watch(directHostProvider(host.id)) == null) return missingHost();
      return ref.watch(remoteConnectionProvider(host));
    case HostKind.relay:
      return ref.watch(remoteConnectionProvider(host));
    case HostKind.computer:
      final known = ref.watch(
        computersProvider.select((s) => host.isThisComputer || !s.loaded || s.byId(host.id) != null),
      );
      if (!known) return missingHost();
      if (!host.isThisComputer && !ref.watch(computersProvider.select((s) => s.loaded))) return const AsyncLoading();
      return ref.watch(remoteConnectionProvider(host));
    case HostKind.local:
      return const AsyncData(null);
  }
}
