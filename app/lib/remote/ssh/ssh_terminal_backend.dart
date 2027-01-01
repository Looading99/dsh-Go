import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dsh_client/dsh_client.dart';

import '../../state/terminal_state.dart';
import 'ssh_transport.dart';

/// Interactive PTY terminal backend over an existing SSH connection, used by
/// agents-only SSH hosts (`hasDsh == false`) so `TerminalPage` works natively
/// without requiring `dsh web`.
class SshTerminalBackend implements TerminalBackend {
  SshTerminalBackend(this._transport, {Stream<void>? reconnected, this.defaultCwd})
    : _reconnected = reconnected ?? const Stream<void>.empty();

  final Future<SshShellTransport> Function() _transport;
  final Stream<void> _reconnected;
  final String? Function()? defaultCwd;

  final Map<String, _SshTab> _tabs = {};
  final Set<String> _closedIds = {};
  bool _disposed = false;
  int _tabOrdinal = 0;

  static const _maxReplayChars = 128 * 1024;
  static const _shellMeta = TerminalShell(path: 'ssh', name: 'SSH');

  @override
  bool get supported => true;

  @override
  bool get offOnHost => false;

  @override
  Stream<void> get reconnected => _reconnected;

  @override
  Future<TerminalEnvironment> environment() async => TerminalEnvironment(cwd: defaultCwd?.call() ?? '');

  @override
  Future<List<TerminalShell>> shells() async => const [];

  @override
  Future<List<TerminalInfo>> list() async => [for (final tab in _tabs.values) tab.info];

  @override
  Future<TerminalInfo> create(String id, {required int cols, required int rows, String? shellPath, String? cwd}) async {
    if (_disposed || _closedIds.contains(id)) {
      throw const DshRemoteException('terminal/unavailable', 'terminal is closed');
    }
    final existing = _tabs[id];
    if (existing != null) return existing.info;

    final startCwd = (cwd != null && cwd.trim().isNotEmpty) ? cwd.trim() : (defaultCwd?.call()?.trim() ?? '');
    final transport = await _transport();
    final channel = await transport.openShell(
      cols: cols.clamp(2, TerminalEnvironment.defaults.maxCols),
      rows: rows.clamp(1, TerminalEnvironment.defaults.maxRows),
      cwd: startCwd.isEmpty ? null : startCwd,
    );
    if (_disposed || _closedIds.contains(id)) {
      unawaited(channel.close().catchError((Object _) {}));
      throw const DshRemoteException('terminal/unavailable', 'terminal is closed');
    }

    final title = _tabs.isEmpty && _tabOrdinal == 0 ? 'SSH' : 'SSH ${++_tabOrdinal}';
    if (_tabOrdinal == 0) _tabOrdinal = 1;
    final tab = _SshTab(
      id: id,
      channel: channel,
      initialInfo: TerminalInfo(
        id: id,
        title: title,
        shell: _shellMeta,
        cwd: startCwd,
        cols: cols,
        rows: rows,
        state: TerminalProcessState.running,
      ),
      maxReplayChars: _maxReplayChars,
    );
    _tabs[id] = tab;
    return tab.info;
  }

  @override
  Future<void> rename(String id, String title) async {
    final tab = _tabs[id];
    if (tab == null) throw const DshRemoteException('terminal/unavailable', 'terminal not found');
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    tab.rename(trimmed);
  }

  @override
  Future<void> close(String id) async {
    _closedIds.add(id);
    final tab = _tabs.remove(id);
    if (tab == null) return;
    await tab.close();
  }

  @override
  Stream<void> retain(String id) {
    late final StreamController<void> controller;
    controller = StreamController<void>(
      onListen: () {
        if (_disposed || !_tabs.containsKey(id)) {
          controller.addError(const DshRemoteException('terminal/unavailable', 'terminal not found'));
          unawaited(controller.close());
          return;
        }
        controller.add(null);
      },
    );
    return controller.stream;
  }

  @override
  TerminalAttachment attach(String id, TerminalEnvironment environment) {
    final tab = _tabs[id];
    final items = StreamController<Object?>();
    if (_disposed || tab == null) {
      scheduleMicrotask(() {
        if (!items.isClosed) {
          items.addError(const DshRemoteException('terminal/unavailable', 'terminal not found'));
          unawaited(items.close());
        }
      });
      return TerminalAttachment.over(
        items: items.stream,
        send: (_) {},
        cancel: () async => items.close(),
        environment: environment,
      );
    }

    final reader = _SshReader(items);
    tab.addReader(reader);
    return TerminalAttachment.over(
      items: items.stream,
      send: (value) => tab.handleCommand(reader, value),
      cancel: () async {
        tab.removeReader(reader);
        if (!items.isClosed) await items.close();
      },
      environment: environment,
    );
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    final tabs = _tabs.values.toList();
    _tabs.clear();
    for (final tab in tabs) {
      unawaited(tab.close().catchError((Object _) {}));
    }
  }
}

class _SshReader {
  _SshReader(this.controller);

  final StreamController<Object?> controller;
  bool writable = false;

  void send(Map<String, Object?> frame) {
    if (!controller.isClosed) controller.add(frame);
  }

  void close() {
    if (!controller.isClosed) unawaited(controller.close());
  }
}

class _SshTab {
  _SshTab({required this.id, required this.channel, required TerminalInfo initialInfo, required this.maxReplayChars})
    : _info = initialInfo {
    _stdoutSub = channel.stdout.listen(_onBytes, onError: _onError);
    _stderrSub = channel.stderr.listen(_onBytes, onError: _onError);
    unawaited(channel.done.then<void>((_) => _onExit(), onError: (_) => _onExit()));
  }

  final String id;
  final SshShellChannel channel;
  final int maxReplayChars;

  TerminalInfo _info;
  TerminalInfo get info => _info;

  final List<_SshReader> _readers = [];
  final StringBuffer _replay = StringBuffer();
  int _sequence = 0;
  bool _closed = false;
  Future<void> _writeChain = Future<void>.value();
  late final StreamSubscription<Uint8List> _stdoutSub;
  late final StreamSubscription<Uint8List> _stderrSub;

  Map<String, Object?> get _infoJson => {
    'id': _info.id,
    'title': _info.title,
    'shell': {'path': _info.shell.path, 'name': _info.shell.name},
    'cwd': _info.cwd,
    'cols': _info.cols,
    'rows': _info.rows,
    'state': _info.state.name,
    if (_info.exitCode != null) 'exitCode': _info.exitCode,
    if (_info.error != null) 'error': _info.error,
  };

  void addReader(_SshReader reader) {
    for (final existing in _readers) {
      if (existing.writable) {
        existing.writable = false;
        existing.send({'type': 'state', 'info': _infoJson, 'writable': false});
      }
    }
    reader.writable = _info.running;
    _readers.add(reader);
    final snapshot = {
      'type': 'snapshot',
      'sequence': _sequence,
      'screen': _replay.toString(),
      'info': _infoJson,
      'writable': reader.writable,
    };
    scheduleMicrotask(() {
      if (!_closed && _readers.contains(reader)) reader.send(snapshot);
    });
  }

  void removeReader(_SshReader reader) {
    _readers.remove(reader);
  }

  void rename(String title) {
    _info = _info.copyWith(title: title);
    _broadcastState();
  }

  void handleCommand(_SshReader reader, Object? value) {
    if (value is! Map) return;
    final seq = value['sequence'];
    if (seq is! int) return;
    if (!_info.running || _closed) {
      reader.send({'type': 'ack', 'sequence': seq, 'refusal': 'not-running'});
      return;
    }
    if (!reader.writable) {
      reader.send({'type': 'ack', 'sequence': seq, 'refusal': 'read-only'});
      return;
    }
    switch (value['type']) {
      case 'write':
        final data = value['data'];
        if (data is! String) return;
        final bytes = Uint8List.fromList(utf8.encode(data));
        _writeChain = _writeChain
            .then((_) async {
              if (_closed || !_info.running) return;
              await channel.write(bytes);
            })
            .then(
              (_) => reader.send({'type': 'ack', 'sequence': seq}),
              onError: (_) => reader.send({'type': 'ack', 'sequence': seq, 'refusal': 'not-running'}),
            );
      case 'resize':
        final cols = value['cols'];
        final rows = value['rows'];
        if (cols is! int || rows is! int) return;
        _writeChain = _writeChain
            .then((_) async {
              if (_closed || !_info.running) return;
              await channel.resize(cols, rows);
              _info = TerminalInfo(
                id: _info.id,
                title: _info.title,
                shell: _info.shell,
                cwd: _info.cwd,
                cols: cols,
                rows: rows,
                state: _info.state,
                exitCode: _info.exitCode,
                error: _info.error,
              );
            })
            .then(
              (_) => reader.send({'type': 'ack', 'sequence': seq}),
              onError: (_) => reader.send({'type': 'ack', 'sequence': seq, 'refusal': 'not-running'}),
            );
    }
  }

  void _onBytes(Uint8List bytes) {
    if (_closed || bytes.isEmpty) return;
    final text = utf8.decode(bytes, allowMalformed: true);
    if (text.isEmpty) return;
    _appendReplay(text);
    final frame = {'type': 'output', 'sequence': ++_sequence, 'data': text};
    for (final reader in List.of(_readers)) {
      reader.send(frame);
    }
  }

  void _appendReplay(String text) {
    _replay.write(text);
    if (_replay.length > maxReplayChars) {
      final keep = _replay.toString().substring(_replay.length - maxReplayChars);
      _replay
        ..clear()
        ..write(keep);
    }
  }

  void _onError(Object _) => _onExit();

  void _onExit() {
    if (_closed || !_info.running) return;
    _info = TerminalInfo(
      id: _info.id,
      title: _info.title,
      shell: _info.shell,
      cwd: _info.cwd,
      cols: _info.cols,
      rows: _info.rows,
      state: TerminalProcessState.exited,
      exitCode: channel.exitCode ?? 0,
    );
    for (final reader in _readers) {
      reader.writable = false;
    }
    _broadcastState();
  }

  void _broadcastState() {
    final json = _infoJson;
    for (final reader in List.of(_readers)) {
      reader.send({'type': 'state', 'info': json, 'writable': reader.writable && _info.running});
    }
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _stdoutSub.cancel();
    await _stderrSub.cancel();
    for (final reader in List.of(_readers)) {
      reader.close();
    }
    _readers.clear();
    await channel.close().catchError((Object _) {});
  }
}
