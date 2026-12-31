import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../l10n/l10n.dart';
import '../../remote/ssh/ssh_key_generation.dart';
import '../../remote/ssh/ssh_link.dart';
import '../../state/android_features.dart';
import '../../state/attachments.dart';
import '../../state/connection_state.dart';
import '../../state/hosts_state.dart';
import '../common/field_paste.dart';
import '../providers/provider_widgets.dart' show FormFieldBlock, FormFieldGroup;
import '../common/app_dialog.dart';
import '../settings/credential_recovery_dialog.dart';
import '../settings/settings_widgets.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import '../theme/theme.dart';
import 'host_key_dialog.dart';
import 'host_removal.dart';
import 'link_progress.dart';
import 'paste_dsh_link.dart';
import '../common/discard_guard.dart';
import '../common/smooth_size.dart';
import '../common/brief_notice.dart';

typedef _AttachDestination = ({(String, int)? ssh, String? host, int? port});

/// Add or edit an SSH host, with a "测试连接" that runs the real connect flow
/// and shows each step.
class SshHostFormPage extends ConsumerStatefulWidget {
  const SshHostFormPage({super.key, this.existing, this.initialDshMode, this.initialStatus});

  /// Null to add a new host.
  final SshHostConfig? existing;

  /// Default connection mode when adding a new host (ignored when [existing] is set).
  final SshDshMode? initialDshMode;

  /// Pre-filled test progress (goldens).
  @visibleForTesting
  final HostLinkStatus? initialStatus;

  @override
  ConsumerState<SshHostFormPage> createState() => _SshHostFormPageState();
}

class _SshHostFormPageState extends ConsumerState<SshHostFormPage> with FieldPaste<SshHostFormPage> {
  late final String _id = widget.existing?.id ?? SshHostConfig.newId();
  late final _name = TextEditingController(text: widget.existing?.name ?? '');
  late final _host = TextEditingController(text: widget.existing?.host ?? '');
  late final _port = TextEditingController(text: '${widget.existing?.port ?? 22}');
  late final _user = TextEditingController(text: widget.existing?.user ?? '');
  late final _command = TextEditingController(text: widget.existing?.launchCommand ?? defaultDshLaunchCommand);
  late final _cwd = TextEditingController(text: widget.existing?.workingDirectory ?? '');
  final _password = TextEditingController();
  final _privateKey = TextEditingController();
  final _passphrase = TextEditingController();
  final _attachToken = TextEditingController();
  late final _tokenFile = TextEditingController(text: widget.existing?.attachTokenFile ?? '');
  late bool _useTokenFile = widget.existing?.attachTokenFile != null;
  late final _remoteHost = TextEditingController(text: widget.existing?.remoteHost ?? defaultDshHost);
  late final _remotePort = TextEditingController(text: '${widget.existing?.remotePort ?? 3080}');
  late SshDshMode _dshMode = widget.existing?.dshMode ?? widget.initialDshMode ?? SshDshMode.managed;
  late bool _compression = widget.existing?.compression ?? true;

  late SshAuthMethod _auth = widget.existing?.auth ?? SshAuthMethod.password;
  late String? _keyType = widget.existing?.hostKeyType;
  late String? _keyFingerprint = widget.existing?.hostKeyFingerprint;
  bool _keyFromTest = false;

  /// `host:port` the pinned key belongs to; a key never follows the host to
  /// another address.
  late String? _keyFor = widget.existing == null ? null : '${widget.existing!.host}:${widget.existing!.port}';
  bool _obscure = true;
  bool _saving = false;
  bool _secretsLoaded = false;
  bool _readFailed = false;

  /// Saved secrets loaded from secure storage; kept out of TextEditingControllers
  /// so editing an existing host never exposes stored credentials in plaintext.
  String? _savedPassword;
  String? _savedPrivateKey;
  String? _savedPassphrase;
  String? _savedAttachToken;
  _AttachDestination? _pastedFor;
  bool _clearSavedPrivateKey = false;
  bool _clearSavedPassphrase = false;

  /// A key generated in this form but not saved yet. The private half stays
  /// out of text fields and goes straight to secure storage on save.
  SshGeneratedKey? _generatedKey;

  /// The public half of an app-generated key already saved for this host.
  SshPublicKeyInfo? _savedPublicKey;
  bool _generatingKey = false;

  bool get _hasSavedPassword => _savedPassword != null && _savedPassword!.isNotEmpty;
  bool get _hasSavedPrivateKey => _savedPrivateKey != null && _savedPrivateKey!.isNotEmpty && !_clearSavedPrivateKey;
  bool get _hasSavedPassphrase => _savedPassphrase != null && _savedPassphrase!.isNotEmpty && !_clearSavedPassphrase;
  _AttachDestination get _attachDestination {
    final host = _host.text.trim();
    final port = int.tryParse(_port.text.trim());
    return (
      ssh: host.isEmpty || port == null ? null : (host, port),
      host: SshDshMode.attachOnly.resolveRemoteHost(_remoteHost.text),
      port: int.tryParse(_remotePort.text.trim()),
    );
  }

  // A new destination must not receive an earlier host's saved login token.
  bool get _hasSavedAttachToken {
    final saved = widget.existing;
    return _savedAttachToken != null &&
        saved != null &&
        _attachDestination == (ssh: (saved.host, saved.port), host: saved.remoteHost, port: saved.remotePort);
  }

  /// A saved generated key counts only while this was a generated-key host;
  /// an imported key must not appear to have been generated here.
  bool get _hasSavedGeneratedKey => _savedPublicKey != null;

  SshPublicKeyInfo? get _publicKeyInfo {
    final generated = _generatedKey;
    if (generated != null) {
      return SshPublicKeyInfo(publicKey: generated.publicKey, fingerprint: generated.fingerprint);
    }
    return _savedPublicKey;
  }

  String get _effectivePassword => _password.text.isNotEmpty ? _password.text : (_savedPassword ?? '');
  String get _effectivePrivateKey {
    if (_auth == SshAuthMethod.generatedKey) {
      return _generatedKey?.privateKey ?? (_hasSavedGeneratedKey ? _savedPrivateKey! : '');
    }
    return _privateKey.text.trim().isNotEmpty
        ? _privateKey.text.trim()
        : (_hasSavedPrivateKey ? _savedPrivateKey! : '');
  }

  String get _effectivePassphrase =>
      _passphrase.text.isNotEmpty ? _passphrase.text : (_hasSavedPassphrase ? _savedPassphrase! : '');
  String get _effectiveAttachToken =>
      _attachToken.text.trim().isNotEmpty ? _attachToken.text.trim() : (_hasSavedAttachToken ? _savedAttachToken! : '');

  /// A problem that isn't about one field (saving failed).
  String? _formError;

  /// What is missing or wrong, shown under the field it is about.
  Map<_F, String> _errors = const {};

  /// To bring the first field with a problem into view.
  final _fieldKeys = {for (final f in _F.values) f: GlobalKey()};

  SshHostLink? _test;
  StreamSubscription<HostLinkStatus>? _testSub;
  late HostLinkStatus? _testStatus = widget.initialStatus;

  bool get _editing => widget.existing != null;

  /// The form as opened (with the saved secrets once they are read).
  late String _clean;
  late final Listenable _edits = Listenable.merge([
    _name,
    _host,
    _port,
    _user,
    _command,
    _cwd,
    _password,
    _privateKey,
    _passphrase,
    _attachToken,
    _tokenFile,
    _remoteHost,
    _remotePort,
  ]);

  String _signature() => jsonEncode({
    'name': _name.text,
    'host': _host.text,
    'port': _port.text,
    'user': _user.text,
    'command': _command.text,
    'cwd': _cwd.text,
    'password': _password.text,
    'privateKey': _privateKey.text,
    'generatedPublicKey': _generatedKey?.publicKey ?? '',
    'passphrase': _passphrase.text,
    'clearPrivateKey': _clearSavedPrivateKey,
    'clearPassphrase': _clearSavedPassphrase,
    'auth': _auth.name,
    'dshMode': _dshMode.name,
    'remoteHost': _remoteHost.text,
    'remotePort': _remotePort.text,
    'attachToken': _attachToken.text,
    'tokenFile': _useTokenFile ? _tokenFile.text : null,
    'compression': _compression,
    'keyType': _keyType,
    'keyFingerprint': _keyFingerprint,
    'keyFor': _keyFor,
  });

  @override
  void initState() {
    super.initState();
    _clean = _signature();
    if (_editing) unawaited(_loadSecrets());
    // The pinned key only shows while the address it belongs to is entered.
    _host.addListener(_onAddress);
    _port.addListener(_onAddress);
    _remoteHost.addListener(_onAddress);
    _remotePort.addListener(_onAddress);
  }

  bool get _keyMatches => _keyFingerprint != null && _keyFor == '${_host.text.trim()}:${_port.text.trim()}';
  bool _lastKeyMatches = true;

  void _onAddress() {
    if (_keyMatches != _lastKeyMatches) setState(() => _lastKeyMatches = _keyMatches);
    final pasted = _pastedFor;
    if (pasted == null) return;
    final current = _attachDestination;
    if (pasted.host != current.host || pasted.port != current.port || pasted.ssh != null && pasted.ssh != current.ssh) {
      _pastedFor = null;
      _attachToken.clear();
      setState(() => _testStatus = null);
    }
  }

  Future<void> _reenterSecrets() async {
    final replace = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(context.l10n.remoteSshReenter),
        content: Text(context.l10n.remoteSshReenterHint),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(context.l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(dialog, true), child: Text(context.l10n.remoteSshReenter)),
        ],
      ),
    );
    if (replace == true && mounted) await _loadSecrets(reenter: true);
  }

  Future<void> _loadSecrets({bool reenter = false}) async {
    if (_readFailed) {
      setState(() {
        _readFailed = false;
        _formError = null;
      });
    }
    final SshSecrets secrets;
    try {
      // Keep every readable credential. Only an explicit decision to
      // re-enter the rest permits a partial read to reach Save.
      secrets = await ref.read(hostsProvider.notifier).loadSecrets(_id, throwOnReadError: !reenter);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _readFailed = true;
        // The Android plugin includes native exception details in its reply.
        _formError = e is PlatformException && e.code == 'secrets_io' && e.message != null
            ? context.l10n.remoteErrReadKey(e.message!)
            : context.l10n.remoteSshCredentialsReadFailed;
      });
      return;
    }
    if (!mounted) return;
    final privateKey = (secrets.privateKey?.trim().isNotEmpty ?? false) ? secrets.privateKey!.trim() : null;
    setState(() {
      _secretsLoaded = true;
      _savedPassword = (secrets.password?.isNotEmpty ?? false) ? secrets.password : null;
      _savedPrivateKey = privateKey;
      _savedPublicKey = widget.existing?.auth == SshAuthMethod.generatedKey && privateKey != null
          ? SshKeyGenerator.publicKeyOf(privateKey)
          : null;
      _savedPassphrase = (secrets.passphrase?.isNotEmpty ?? false) ? secrets.passphrase : null;
      _savedAttachToken = (secrets.attachToken?.trim().isNotEmpty ?? false) ? secrets.attachToken!.trim() : null;
    });
  }

  @override
  void dispose() {
    _savedPassword = null;
    _savedPrivateKey = null;
    _savedPassphrase = null;
    _savedAttachToken = null;
    _generatedKey = null;
    _savedPublicKey = null;
    unawaited(_testSub?.cancel());
    unawaited(_test?.close());
    for (final c in [
      _name,
      _host,
      _port,
      _user,
      _command,
      _cwd,
      _password,
      _privateKey,
      _passphrase,
      _attachToken,
      _tokenFile,
      _remoteHost,
      _remotePort,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  /// The config as typed; null (with [_errors] set) when incomplete.
  SshHostConfig? _draft() {
    final host = _host.text.trim();
    final user = _user.text.trim();
    final port = int.tryParse(_port.text.trim());
    final remoteHost = _dshMode.resolveRemoteHost(_remoteHost.text);
    final remotePort = _dshMode.resolveRemotePort(int.tryParse(_remotePort.text.trim()));
    final errors = <_F, String>{
      if (host.isEmpty) _F.host: context.l10n.remoteSshAddressRequired,
      if (user.isEmpty) _F.user: context.l10n.remoteSshUsernameRequired,
      if (port == null || port <= 0 || port > 65535) _F.port: '1–65535',
      if (_auth == SshAuthMethod.password && _effectivePassword.isEmpty)
        _F.password: context.l10n.remoteSshPasswordRequired,
      if (_auth == SshAuthMethod.privateKey && _effectivePrivateKey.isEmpty)
        _F.key: context.l10n.remoteSshKeyRequired,
      if (_auth == SshAuthMethod.generatedKey && _effectivePrivateKey.isEmpty)
        _F.key: context.l10n.remoteSshKeyGenerateRequired,
      if (remoteHost == null) _F.remoteHost: context.l10n.remoteSshAddressRequired,
      if (remotePort == null) _F.remotePort: '1–65535',
      if (_dshMode == SshDshMode.attachOnly && _useTokenFile && _tokenFile.text.trim().isEmpty)
        _F.attachToken: context.l10n.remoteTokenFileRequired,
      if (_dshMode == SshDshMode.attachOnly && !_useTokenFile && _effectiveAttachToken.isEmpty)
        _F.attachToken: context.l10n.remoteErrAttachSettings,
    };
    setState(() {
      _errors = errors;
      if (!_editing || _secretsLoaded) _formError = null;
    });
    if (errors.isNotEmpty) {
      final first = _F.values.firstWhere(errors.containsKey);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final target = _fieldKeys[first]!.currentContext;
        if (target == null || !target.mounted) return;
        unawaited(
          Scrollable.ensureVisible(
            target,
            alignment: 0.3,
            duration: AppMotion.of(context, AppMotion.emphasized),
            curve: AppMotion.glide,
          ),
        );
      });
      return null;
    }
    // A link can be pasted before filling in SSH. Bind that first destination
    // once the completed form is used, not on the first character typed.
    if (_pastedFor != null) _pastedFor = _attachDestination;
    final keyValid = _keyFor == '$host:$port';
    return SshHostConfig(
      id: _id,
      name: _name.text.trim().isEmpty ? host : _name.text.trim(),
      host: host,
      port: port!,
      user: user,
      auth: _auth,
      dshMode: _dshMode,
      remoteHost: remoteHost!,
      remotePort: remotePort!,
      attachTokenFile: _dshMode == SshDshMode.attachOnly && _useTokenFile ? _tokenFile.text.trim() : null,
      compression: _compression,
      launchCommand: _command.text.trim().isEmpty ? defaultDshLaunchCommand : _command.text.trim(),
      workingDirectory: _cwd.text.trim().isEmpty ? null : _cwd.text.trim(),
      hostKeyType: keyValid ? _keyType : null,
      hostKeyFingerprint: keyValid ? _keyFingerprint : null,
    );
  }

  /// Typing in a field clears its error.
  void _edited(_F field) {
    if (_errors.containsKey(field) || (_savedAttachToken != null && _dshMode == SshDshMode.attachOnly)) {
      setState(() => _errors = {..._errors}..remove(field));
    }
  }

  void _editedSecret(_F? field, bool hasSaved) {
    if ((field != null && _errors.containsKey(field)) || hasSaved) {
      setState(() {
        if (field != null) _errors = {..._errors}..remove(field);
      });
    }
  }

  void _clearPrivateKey() {
    setState(() {
      _clearSavedPrivateKey = true;
      _privateKey.clear();
      _errors = {..._errors}..remove(_F.key);
    });
  }

  void _clearPassphrase() {
    setState(() {
      _clearSavedPassphrase = true;
      _passphrase.clear();
    });
  }

  SshSecrets get _secrets => SshSecrets(
    password: _auth == SshAuthMethod.password ? _effectivePassword : null,
    privateKey: switch (_auth) {
      SshAuthMethod.password || SshAuthMethod.none => null,
      SshAuthMethod.privateKey || SshAuthMethod.generatedKey => _effectivePrivateKey,
    },
    passphrase: _auth == SshAuthMethod.privateKey ? _effectivePassphrase : null,
    attachToken: _useTokenFile ? null : _effectiveAttachToken,
  );

  Future<void> _runTest({bool restart = false}) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final config = _draft();
    if (config == null) return;
    await _testSub?.cancel();
    await _test?.close();
    final secrets = _secrets;
    final link = SshHostLink(
      config: config,
      loadSecrets: () async => secrets,
      promptHostKey: (prompt) async => mounted && await confirmHostKey(context, prompt),
      pinHostKey: (key) async {
        if (mounted) {
          setState(() {
            _keyType = key.type;
            _keyFingerprint = key.fingerprint;
            _keyFromTest = true;
            _keyFor = '${config.host}:${config.port}';
          });
        }
      },
      transportFactory: ref.read(sshTransportFactoryProvider),
      retryFirstOpen: false,
    );
    _test = link;
    setState(() => _testStatus = const HostLinkStatus(HostLinkPhase.connecting, step: HostLinkStep.connect));
    _testSub = link.statuses.listen((s) {
      if (mounted && s.phase != HostLinkPhase.idle) setState(() => _testStatus = s);
    });
    try {
      if (restart) {
        await link.restartManaged();
      } else {
        await link.open();
      }
    } catch (_) {
      // Shown in the progress card.
    } finally {
      await _testSub?.cancel();
      _testSub = null;
      if (identical(_test, link)) {
        _test = null;
        // The terminal status may have painted before async cleanup finished.
        if (mounted) setState(() {});
      }
      // The remote dsh keeps running for the real connection; only our
      // test session closes.
      await link.close();
    }
  }

  /// Makes a new Ed25519 key on this phone for this host. The private half
  /// stays in memory until 保存, then goes straight to secure storage.
  Future<void> _generateKey() async {
    if (_generatingKey || (_editing && !_secretsLoaded)) return;
    setState(() {
      _generatingKey = true;
      _formError = null;
    });
    try {
      final generated = await SshKeyGenerator.generateEd25519(comment: SshKeyGenerator.commentForHost(_id));
      if (!mounted) return;
      setState(() {
        _generatedKey = generated;
        _generatingKey = false;
        _errors = {..._errors}..remove(_F.key);
        _testStatus = null;
      });
      showBriefNotice(context, context.l10n.remoteSshKeyGenerated);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _generatingKey = false;
        _formError = context.l10n.remoteErrGenerateKey('$e');
      });
    }
  }

  /// The first key needs no confirmation; replacing one must warn that its
  /// public half stops working on the server.
  Future<void> _regenerateKey() async {
    if (_publicKeyInfo == null) {
      await _generateKey();
      return;
    }
    final ok = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(context.l10n.remoteRegenerateKeyTitle),
        content: Text(context.l10n.remoteRegenerateKeyBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(context.l10n.commonCancel)),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: DshColors.of(dialog).danger,
              foregroundColor: DshColors.of(dialog).onDanger,
            ),
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(context.l10n.remoteRegenerateKey),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    await _generateKey();
  }

  Future<void> _copyPublicKey() async {
    final key = _publicKeyInfo?.publicKey;
    if (key == null) return;
    await Clipboard.setData(ClipboardData(text: key));
    if (!mounted) return;
    showBriefNotice(context, context.l10n.commonCopied);
  }

  Future<void> _sharePublicKey() async {
    final key = _publicKeyInfo?.publicKey;
    if (key == null) return;
    try {
      await SharePlus.instance.share(ShareParams(text: key));
    } catch (_) {
      if (mounted) showBriefNotice(context, context.l10n.commonFailedTryAgain);
    }
  }

  Future<void> _confirmRestart() async {
    final ok = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(context.l10n.remoteRestartManaged),
        content: Text(context.l10n.remoteRestartManagedWarning),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(context.l10n.commonCancel)),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: DshColors.of(dialog).danger,
              foregroundColor: DshColors.of(dialog).onDanger,
            ),
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(context.l10n.remoteRestartManaged),
          ),
        ],
      ),
    );
    if (ok == true && mounted) await _runTest(restart: true);
  }

  Future<void> _save() async {
    if (_editing && !_secretsLoaded) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final config = _draft();
    if (config == null) return;
    setState(() => _saving = true);
    try {
      final secrets = _secrets;
      final credentialsChanged =
          widget.existing?.connectionKey == config.connectionKey &&
          (secrets.password != _savedPassword ||
              secrets.privateKey != _savedPrivateKey ||
              (secrets.passphrase ?? '') != (_savedPassphrase ?? '') ||
              (secrets.attachToken ?? '') != (_savedAttachToken ?? ''));
      final container = ProviderScope.containerOf(context, listen: false);
      final saved = await ref.read(hostsProvider.notifier).saveSsh(config, secrets: secrets);
      if (credentialsChanged) {
        container.invalidate(hostLinkProvider(HostRef.ssh(config.id)));
      }
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      if (!saved) {
        setState(() => _formError = context.l10n.commonSaveFailed);
        return;
      }
      Navigator.of(context).pop(config);
    } catch (e) {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        setState(() => _formError = context.l10n.commonSaveFailed);
        // Cleared or not, nothing was saved: the form stays filled in.
        await offerCredentialRecovery(context, ref, e);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _resetKey() async {
    final ok = await showAppDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(context.l10n.remoteHostKeyResetTitle),
        content: Text(context.l10n.remoteHostKeyResetBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false), child: Text(context.l10n.commonCancel)),
          // Weakens the one check against an impostor: the danger colour, as
          // 「重新信任」 has.
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: DshColors.of(dialog).danger,
              foregroundColor: DshColors.of(dialog).onDanger,
            ),
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(context.l10n.remoteReset),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    // A key accepted during "Test" belongs to the draft until Save.
    if (_editing && !_keyFromTest) {
      final saved = await ref.read(hostsProvider.notifier).resetHostKey(widget.existing!);
      if (!mounted) return;
      if (!saved) {
        setState(() => _formError = context.l10n.commonSaveFailed);
        return;
      }
    }
    setState(() {
      _keyType = null;
      _keyFingerprint = null;
      _testStatus = null;
    });
  }

  Future<void> _delete() async {
    final removed = await removeSshHost(context, ref, widget.existing!);
    if (removed == null || !mounted || ModalRoute.of(context)?.isCurrent != true) return;
    if (!removed) {
      setState(() => _formError = context.l10n.featuresDeleteFailed);
      return;
    }
    Navigator.of(context).pop();
  }

  Future<void> _pasteKey() async {
    final text = await readClipboard();
    if (!mounted) return;
    if (text != null && text.trim().isNotEmpty) {
      setState(() {
        _privateKey.text = text.trim();
        _errors = {..._errors}..remove(_F.key);
      });
    }
  }

  /// A key file from the phone (Download, a file manager, a cloud drive), for
  /// people who'd rather not move a private key through the clipboard.
  Future<void> _importKey() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);
    String? text;
    try {
      text = await ref.read(attachmentPickerProvider).pickTextFile();
    } catch (e) {
      if (!mounted) return;
      messenger?.showSnackBar(
        SnackBar(content: Text(l10n.remoteErrReadKey((e is FormatException ? e.message : e).toString()))),
      );
      return;
    }
    if (text == null || !mounted) return;
    if (!text.contains('PRIVATE KEY-----')) {
      messenger?.showSnackBar(SnackBar(content: Text(l10n.remoteErrPublicKeyFile)));
      return;
    }
    setState(() {
      _privateKey.text = text!.trim();
      _errors = {..._errors}..remove(_F.key);
    });
    messenger?.showBriefNotice(l10n.remotePrivateKeyImported);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final os = ref.watch(operatingSystemProvider);
    const installCommand = 'npm i -g @deepseek-ai/dsh';
    final installHint = l10n.remoteSshInstallCommand(installCommand).split(installCommand);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = DshColors.of(context);
    final testing = _test != null;
    final mono = AppType.mono(size: 15, color: scheme.onSurface, height: 1.4);

    final page = AppPage.list(
      title: _editing ? l10n.remoteEditHost : l10n.remoteAddSshHost,
      subtitle: _editing ? null : Text(l10n.remoteSshHostIntro),
      // One column, not a lazy list: every field stays built so the first one
      // with a problem can be scrolled into view.
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SettingsSection(
              title: l10n.remoteHostBasicInfo,
              children: [
                FormFieldGroup(
                  children: [
                    FormFieldBlock(
                      label: l10n.commonName,
                      child: TextField(
                        controller: _name,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(hintText: l10n.remoteHostNameHint),
                      ),
                    ),
                    FormFieldBlock(
                      key: _fieldKeys[_F.host],
                      error: _errors[_F.host],
                      label: l10n.remoteHost,
                      child: TextField(
                        controller: _host,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        textInputAction: TextInputAction.next,
                        style: mono,
                        onChanged: (_) => _edited(_F.host),
                        decoration: InputDecoration(
                          hintText: l10n.remoteHostAddressHint,
                          error: _errors[_F.host] == null ? null : const SizedBox.shrink(),
                        ),
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: FormFieldBlock(
                            key: _fieldKeys[_F.user],
                            error: _errors[_F.user],
                            label: l10n.remoteUsername,
                            child: TextField(
                              controller: _user,
                              autocorrect: false,
                              textInputAction: TextInputAction.next,
                              style: mono,
                              onChanged: (_) => _edited(_F.user),
                              decoration: InputDecoration(
                                hintText: 'me',
                                error: _errors[_F.user] == null ? null : const SizedBox.shrink(),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 96,
                          child: FormFieldBlock(
                            key: _fieldKeys[_F.port],
                            error: _errors[_F.port],
                            label: l10n.remotePort,
                            child: TextField(
                              controller: _port,
                              keyboardType: TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              textInputAction: TextInputAction.next,
                              style: mono,
                              onChanged: (_) => _edited(_F.port),
                              decoration: InputDecoration(
                                error: _errors[_F.port] == null ? null : const SizedBox.shrink(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SettingsSection(
              title: l10n.remoteAuthentication,
              footer: Text(switch (_auth) {
                SshAuthMethod.none => l10n.remoteSshNoCredentialsHelp,
                SshAuthMethod.generatedKey => l10n.remoteGeneratedKeyStorageHelp,
                SshAuthMethod.password => switch (os) {
                  'ohos' => l10n.harmonyPasswordStorageHelp,
                  'ios' => l10n.remotePasswordStorageHelpIos,
                  _ => l10n.remotePasswordStorageHelp,
                },
                SshAuthMethod.privateKey => switch (os) {
                  'ohos' => l10n.harmonyKeyStorageHelp,
                  'ios' => l10n.remoteKeyStorageHelpIos,
                  _ => l10n.remoteKeyStorageHelp,
                },
              }),
              children: [
                FormFieldGroup(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: SegmentedPill<SshAuthMethod>(
                        segments: [
                          PillSegment(SshAuthMethod.password, l10n.remotePassword),
                          PillSegment(SshAuthMethod.privateKey, l10n.remotePrivateKey),
                          PillSegment(SshAuthMethod.generatedKey, l10n.remoteGenerateKey),
                          PillSegment(SshAuthMethod.none, l10n.remoteSshNoCredentials),
                        ],
                        selected: _auth,
                        onChanged: (v) => setState(() => _auth = v),
                      ),
                    ),
                    if (_auth == SshAuthMethod.password)
                      FormFieldBlock(
                        key: _fieldKeys[_F.password],
                        error: _errors[_F.password],
                        label: l10n.remotePassword,
                        helper: _hasSavedPassword && _password.text.isEmpty ? l10n.remotePasswordSavedKeep : null,
                        child: TextField(
                          controller: _password,
                          obscureText: _obscure,
                          obscuringCharacter: '•',
                          autocorrect: false,
                          enableSuggestions: false,
                          enableIMEPersonalizedLearning: false,
                          keyboardType: TextInputType.visiblePassword,
                          onChanged: (_) => _editedSecret(_F.password, _hasSavedPassword),
                          decoration: InputDecoration(
                            error: _errors[_F.password] == null ? null : const SizedBox.shrink(),
                            suffixIcon: IconButton(
                              tooltip: _obscure ? l10n.remoteShow : l10n.commonHide,
                              icon: Icon(_obscure ? AppIcons.showSecret : AppIcons.hideSecret, size: 20),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                        ),
                      )
                    else if (_auth == SshAuthMethod.privateKey) ...[
                      FormFieldBlock(
                        key: _fieldKeys[_F.key],
                        error: _errors[_F.key],
                        label: l10n.remotePrivateKey,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _SmallTextButton(label: l10n.remoteImportKeyFile, onPressed: _importKey),
                            _SmallTextButton(label: l10n.commonPaste, onPressed: _pasteKey),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_hasSavedPrivateKey && _privateKey.text.trim().isEmpty)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: DecoratedBox(
                                  key: const ValueKey('ssh-saved-private-key-banner'),
                                  decoration: BoxDecoration(
                                    color: colors.success.withValues(
                                      alpha: theme.brightness == Brightness.dark ? 0.14 : 0.08,
                                    ),
                                    borderRadius: AppShape.radiusSm,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(10, 6, 4, 6),
                                    child: Row(
                                      children: [
                                        Icon(AppIcons.verified, size: 16, color: colors.success),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            l10n.remotePrivateKeySavedKeep,
                                            style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurface),
                                          ),
                                        ),
                                        _SmallTextButton(
                                          key: const ValueKey('ssh-clear-private-key'),
                                          label: l10n.commonClear,
                                          onPressed: _clearPrivateKey,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            TextField(
                              controller: _privateKey,
                              minLines: 3,
                              maxLines: 6,
                              autocorrect: false,
                              enableSuggestions: false,
                              enableIMEPersonalizedLearning: false,
                              keyboardType: TextInputType.multiline,
                              onChanged: (_) => _editedSecret(_F.key, _hasSavedPrivateKey),
                              style: AppType.mono(size: 12, color: scheme.onSurface, height: 1.45),
                              decoration: InputDecoration(
                                hintText: '-----BEGIN OPENSSH PRIVATE KEY-----\n…',
                                hintStyle: AppType.mono(size: 12, color: colors.textTertiary, height: 1.45),
                                error: _errors[_F.key] == null ? null : const SizedBox.shrink(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      FormFieldBlock(
                        label: l10n.remotePrivateKeyPassword,
                        helper: _hasSavedPassphrase && _passphrase.text.isEmpty ? l10n.remotePassphraseSavedKeep : null,
                        trailing: _hasSavedPassphrase && _passphrase.text.isEmpty
                            ? _SmallTextButton(
                                key: const ValueKey('ssh-clear-passphrase'),
                                label: l10n.commonClear,
                                onPressed: _clearPassphrase,
                              )
                            : null,
                        child: TextField(
                          controller: _passphrase,
                          obscureText: true,
                          obscuringCharacter: '•',
                          autocorrect: false,
                          enableSuggestions: false,
                          enableIMEPersonalizedLearning: false,
                          onChanged: (_) => _editedSecret(null, _hasSavedPassphrase),
                        ),
                      ),
                    ] else if (_auth == SshAuthMethod.generatedKey)
                      _GeneratedKeyField(
                        key: _fieldKeys[_F.key],
                        publicKey: _publicKeyInfo?.publicKey,
                        fingerprint: _publicKeyInfo?.fingerprint,
                        loading: _editing && !_secretsLoaded,
                        generating: _generatingKey,
                        error: _errors[_F.key],
                        onGenerate: _generateKey,
                        onRegenerate: _regenerateKey,
                        onCopy: _copyPublicKey,
                        onShare: _sharePublicKey,
                      ),
                  ],
                ),
              ],
            ),
            SettingsSection(
              title: l10n.remoteSshConnectionMode,
              footer: _dshMode == SshDshMode.none
                  ? Text(l10n.remoteSshAgentHostFooter)
                  : Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: installHint.first),
                          TextSpan(
                            text: installCommand,
                            style: AppType.monoLabel(color: scheme.onSurfaceVariant),
                          ),
                          TextSpan(text: installHint.last),
                        ],
                      ),
                    ),
              children: [
                FormFieldGroup(
                  children: [
                    FormFieldBlock(
                      label: l10n.remoteDshMode,
                      helper: switch (_dshMode) {
                        SshDshMode.none => l10n.remoteSshModeAgentHostHelp,
                        SshDshMode.managed => l10n.remoteManagedHelp,
                        SshDshMode.attachOnly => l10n.remoteAttachOnlyHelp,
                      },
                      child: SegmentedPill<SshDshMode>(
                        segments: [
                          PillSegment(SshDshMode.none, l10n.remoteAgentsOnly),
                          PillSegment(SshDshMode.managed, l10n.remoteManaged),
                          PillSegment(SshDshMode.attachOnly, l10n.remoteAttachOnly),
                        ],
                        selected: _dshMode,
                        onChanged: (v) => setState(() {
                          _dshMode = v;
                          _testStatus = null;
                        }),
                      ),
                    ),
                    if (_dshMode == SshDshMode.managed)
                      FormFieldBlock(
                        label: l10n.remoteStartCommand,
                        helper: l10n.remoteStartCommandHelp,
                        child: TextField(controller: _command, autocorrect: false, style: mono),
                      )
                    else if (_dshMode == SshDshMode.attachOnly) ...[
                      FormFieldBlock(
                        key: _fieldKeys[_F.remoteHost],
                        error: _errors[_F.remoteHost],
                        label: l10n.remoteDshHost,
                        helper: _dshMode.resolveRemoteHost(_remoteHost.text) == defaultDshHost
                            ? null
                            : l10n.remoteDshHostHint,
                        child: TextField(
                          key: const ValueKey('ssh-dsh-host'),
                          controller: _remoteHost,
                          keyboardType: TextInputType.url,
                          autocorrect: false,
                          enableSuggestions: false,
                          decoration: const InputDecoration(hintText: defaultDshHost),
                          style: mono,
                          onChanged: (_) => setState(() {
                            _errors = {..._errors}..remove(_F.remoteHost);
                            _testStatus = null;
                          }),
                        ),
                      ),
                      FormFieldBlock(
                        key: _fieldKeys[_F.remotePort],
                        error: _errors[_F.remotePort],
                        label: l10n.remoteDshPort,
                        child: TextField(
                          controller: _remotePort,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          style: mono,
                          onChanged: (_) => _edited(_F.remotePort),
                        ),
                      ),
                      FormFieldBlock(
                        key: _fieldKeys[_F.attachToken],
                        error: _errors[_F.attachToken],
                        label: l10n.remoteDshToken,
                        trailing: _useTokenFile
                            ? null
                            : PasteDshLink(
                                onPaste: (link) {
                                  final url = link?.baseUri;
                                  if (link == null ||
                                      url == null ||
                                      url.scheme != 'http' ||
                                      url.host.isEmpty ||
                                      url.path.isNotEmpty) {
                                    setState(() => _errors = {..._errors, _F.attachToken: l10n.remotePasteDshSshError});
                                    return;
                                  }
                                  setState(() {
                                    _remoteHost.text = url.host;
                                    _remotePort.text = url.port.toString();
                                    _attachToken.text = link.token;
                                    _pastedFor = _attachDestination;
                                    _testStatus = null;
                                    _errors = {..._errors}
                                      ..remove(_F.remoteHost)
                                      ..remove(_F.remotePort)
                                      ..remove(_F.attachToken);
                                  });
                                },
                              ),
                        helper: _useTokenFile
                            ? l10n.remoteTokenFileHelp
                            : _hasSavedAttachToken && _attachToken.text.trim().isEmpty
                            ? l10n.remoteAttachTokenSavedKeep
                            : l10n.remoteDshTokenHelp,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SegmentedPill<bool>(
                              segments: [
                                PillSegment(false, l10n.remoteTokenManual),
                                PillSegment(true, l10n.remoteTokenFile),
                              ],
                              selected: _useTokenFile,
                              onChanged: (v) => setState(() {
                                _useTokenFile = v;
                                _errors = {..._errors}..remove(_F.attachToken);
                                _testStatus = null;
                              }),
                            ),
                            const SizedBox(height: 8),
                            if (_useTokenFile)
                              TextField(
                                key: const ValueKey('ssh-token-file'),
                                controller: _tokenFile,
                                autocorrect: false,
                                enableSuggestions: false,
                                style: mono,
                                decoration: const InputDecoration(hintText: '~/.dsh/web.token'),
                                onChanged: (_) => _edited(_F.attachToken),
                              )
                            else
                              TextField(
                                controller: _attachToken,
                                obscureText: true,
                                autocorrect: false,
                                enableSuggestions: false,
                                enableIMEPersonalizedLearning: false,
                                onChanged: (_) {
                                  _pastedFor = null;
                                  _editedSecret(_F.attachToken, _hasSavedAttachToken);
                                },
                              ),
                          ],
                        ),
                      ),
                    ],
                    FormFieldBlock(
                      label: l10n.remoteWorkingDirectory,
                      helper: _dshMode == SshDshMode.attachOnly
                          ? l10n.remoteAttachWorkingDirectoryHelp
                          : l10n.remoteWorkingDirectoryHelp,
                      child: TextField(
                        controller: _cwd,
                        autocorrect: false,
                        style: mono,
                        decoration: InputDecoration(
                          hintText: _dshMode == SshDshMode.attachOnly ? '/srv/code' : '~/code',
                        ),
                      ),
                    ),
                  ],
                ),
                SettingsSwitchTile(
                  key: const ValueKey('ssh-form-compression'),
                  title: l10n.remoteSshCompression,
                  subtitle: l10n.remoteSshCompressionHelp,
                  value: _compression,
                  onChanged: (v) => setState(() => _compression = v),
                ),
                if (_dshMode == SshDshMode.managed)
                  TextButton(
                    onPressed: testing || _saving ? null : _confirmRestart,
                    child: Text(l10n.remoteRestartManaged),
                  ),
              ],
            ),
            SettingsSection(
              title: l10n.remoteHostFingerprint,
              children: [
                if (!_keyMatches)
                  SettingsTile(
                    icon: AppIcons.fingerprint,
                    tinted: false,
                    title: l10n.remoteHostKeyNotConfirmed,
                    subtitle: l10n.remoteHostKeyFirstCheck,
                  )
                else
                  Padding(
                    padding: const EdgeInsets.fromLTRB(SettingsMetrics.inset, 10, SettingsMetrics.trailingPad, 10),
                    child: Row(
                      children: [
                        SizedBox.square(
                          dimension: SettingsMetrics.icon,
                          child: Icon(AppIcons.verified, size: SettingsMetrics.lineGlyph, color: colors.success),
                        ),
                        const SizedBox(width: SettingsMetrics.iconGap),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                PresentedHostKey(_keyType ?? '', _keyFingerprint!).shortType,
                                style: AppType.monoLabel(color: colors.textTertiary),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _keyFingerprint!,
                                style: AppType.mono(size: 12, color: scheme.onSurfaceVariant, height: 1.45),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        _SmallTextButton(label: l10n.remoteReset, onPressed: _resetKey),
                      ],
                    ),
                  ),
              ],
            ),
            _Reveal(
              child: _testStatus == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      child: LinkProgressCard(status: _testStatus!, onRetry: testing ? null : _runTest),
                    ),
            ),
            if (_formError case final error?)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: Text(error, style: theme.textTheme.bodySmall?.copyWith(color: colors.danger)),
              ),
            if (_readFailed)
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  TextButton(onPressed: _loadSecrets, child: Text(l10n.commonRetry)),
                  TextButton(onPressed: _reenterSecrets, child: Text(l10n.remoteSshReenter)),
                ],
              ),
            if (_editing)
              Center(
                child: TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: colors.danger),
                  onPressed: _delete,
                  icon: const Icon(AppIcons.delete, size: 19),
                  label: Text(l10n.remoteDeleteHost),
                ),
              ),
            const SizedBox(height: _FormBar.height),
          ],
        ),
      ],
    );

    return DiscardGuard(
      listenable: _edits,
      isDirty: () => !_saving && _signature() != _clean,
      child: Stack(
        children: [
          page,
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.viewInsetsOf(context).bottom,
            child: _FormBar(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: testing || _saving ? null : _runTest,
                    icon: testing
                        ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(AppIcons.testConnection, size: 19),
                    label: Text(testing ? l10n.remoteTesting : l10n.remoteTestConnection),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(onPressed: _saving ? null : _save, child: Text(l10n.commonSave)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A generated key: show only its public half, with copy/share and a guarded
/// regenerate action. The private key never reaches a text field.
class _GeneratedKeyField extends StatelessWidget {
  const _GeneratedKeyField({
    super.key,
    required this.publicKey,
    required this.fingerprint,
    required this.loading,
    required this.generating,
    required this.error,
    required this.onGenerate,
    required this.onRegenerate,
    required this.onCopy,
    required this.onShare,
  });

  final String? publicKey;
  final String? fingerprint;
  final bool loading;
  final bool generating;
  final String? error;
  final VoidCallback onGenerate;
  final VoidCallback onRegenerate;
  final VoidCallback onCopy;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = DshColors.of(context);
    if (loading) {
      return const Padding(
        key: ValueKey('ssh-generated-key-loading'),
        padding: EdgeInsets.only(top: 8, bottom: 24),
        child: Center(child: SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))),
      );
    }
    final key = publicKey;
    if (key == null) {
      return FormFieldBlock(
        error: error,
        label: l10n.remoteSshPublicKey,
        helper: l10n.remoteGeneratedKeyEmpty,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.tonalIcon(
            key: const ValueKey('ssh-generate-key'),
            onPressed: generating ? null : onGenerate,
            icon: generating
                ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(AppIcons.apiKey, size: 18),
            label: Text(l10n.remoteGenerateKey),
          ),
        ),
      );
    }
    return FormFieldBlock(
      error: error,
      label: l10n.remoteSshPublicKey,
      helper: l10n.remoteSshPublicKeyHelp,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SmallTextButton(key: const ValueKey('ssh-copy-public-key'), label: l10n.commonCopy, onPressed: onCopy),
          _SmallTextButton(key: const ValueKey('ssh-share-public-key'), label: l10n.commonShare, onPressed: onShare),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DecoratedBox(
            key: const ValueKey('ssh-generated-public-key'),
            decoration: ShapeDecoration(
              color: colors.codeWellBg,
              shape: Squircle.border(AppShape.md, side: BorderSide(color: colors.codeWellBorder, width: 0.5)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: SelectableText(key, style: AppType.mono(size: 12, color: colors.codeWellFg, height: 1.5)),
            ),
          ),
          if (fingerprint case final fp?) ...[
            const SizedBox(height: 8),
            Text(
              l10n.remoteSshPublicKeyFingerprint(fp),
              style: theme.textTheme.bodySmall?.copyWith(color: colors.textTertiary, height: 1.5),
            ),
          ],
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const ValueKey('ssh-regenerate-key'),
              onPressed: generating ? null : onRegenerate,
              icon: generating
                  ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(AppIcons.regenerate, size: 18),
              label: Text(l10n.remoteRegenerateKey),
            ),
          ),
        ],
      ),
    );
  }
}

/// The fields of a form page.
enum _F { host, user, port, password, key, remoteHost, remotePort, attachToken }

/// A compact text action in a field label row; its label ends flush with the
/// field's edge.
class _SmallTextButton extends StatelessWidget {
  const _SmallTextButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        minimumSize: const Size(0, 28),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
        textStyle: Theme.of(context).textTheme.labelMedium,
      ),
      onPressed: onPressed,
      child: Text(label),
    );
  }
}

/// The form page's bottom bar: the actions stay put above the page (and above
/// the keyboard), over a soft fade of the page background.
class _FormBar extends StatelessWidget {
  const _FormBar({required this.children});

  final List<Widget> children;

  /// Room to leave at the end of the page so nothing hides under the bar.
  static const height = 88.0;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom > 0 ? 0.0 : MediaQuery.viewPaddingOf(context).bottom;
    final base = DshSurfaces.of(context).backdropBottom;
    // The page fades out above the keys; under them the bar is solid, so
    // nothing scrolls through a tonal or disabled fill.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [base.withValues(alpha: 0), base],
            ),
          ),
          child: const SizedBox(height: 24),
        ),
        ColoredBox(
          color: base,
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 12 + bottom),
            child: Row(children: children),
          ),
        ),
      ],
    );
  }
}

/// [AnimatedSize] unless animations are off (a zero-duration AnimatedSize
/// re-dirties itself during layout).
class _Reveal extends StatelessWidget {
  const _Reveal({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.of(context, AppMotion.standard);
    if (duration == Duration.zero) return child;
    return SmoothSize(duration: duration, curve: AppMotion.std, alignment: Alignment.topCenter, child: child);
  }
}
