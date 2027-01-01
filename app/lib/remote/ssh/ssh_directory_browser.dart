import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';

import 'remote_shell.dart';

/// Browses and creates directories over an existing SSH shell for agents-only
/// SSH hosts that do not run `dsh web` (`hasDsh == false`).
class SshDirectoryBrowser {
  SshDirectoryBrowser(this._shell);

  final Future<RemoteShell> Function() _shell;

  static const _maxEntries = 1000;
  static final _windowsDrive = RegExp(r'^[A-Za-z]:[/\\]');
  static final _windowsRoot = RegExp(r'^[A-Za-z]:/$');

  Future<DirectoryLevel> list([String? path]) async {
    final requested = path?.trim();
    if (requested != null && requested.isNotEmpty && !_isAbsolute(requested)) {
      throw DshRemoteException(WorkspaceErrors.unreadable, 'path must be absolute', {'path': requested});
    }
    final target = (requested == null || requested.isEmpty) ? r'"$H"' : shQuote(requested);
    final script =
        '''
H="\$HOME"
if [ -n "\$USERPROFILE" ] && command -v cygpath >/dev/null 2>&1; then H="\$(cygpath -m "\$USERPROFILE")"; fi
T=$target
if [ ! -d "\$T" ] || [ ! -r "\$T" ] || ! cd -P -- "\$T" 2>/dev/null; then
  printf 'DSHDIR ERR unreadable\\n'
  exit 0
fi
P="\$(pwd -P)"
if [ -n "\$USERPROFILE" ] && command -v cygpath >/dev/null 2>&1; then P="\$(cygpath -m "\$P")"; fi
printf 'DSHDIR HOME %s\\n' "\$H"
printf 'DSHDIR PATH %s\\n' "\$P"
N=0
for f in .* *; do
  [ "\$f" = "." ] || [ "\$f" = ".." ] && continue
  [ -d "\$f" ] || continue
  case "\$f" in *'
'*) continue ;; esac
  N=\$((N + 1))
  if [ "\$N" -gt $_maxEntries ]; then
    printf 'DSHDIR TRUNCATED\\n'
    break
  fi
  printf 'DSHDIR DIR %s\\n' "\$f"
done
printf 'DSHDIR DONE\\n'
''';

    final result = await _run(script);
    String? home;
    String? resolvedPath;
    String? error;
    var truncated = false;
    var done = false;
    final names = <String>[];

    for (final raw in const LineSplitter().convert(result.stdout)) {
      final line = raw.endsWith('\r') ? raw.substring(0, raw.length - 1) : raw;
      if (line.startsWith('DSHDIR ERR ')) {
        error = line.substring(11).trim();
      } else if (line.startsWith('DSHDIR HOME ')) {
        home = line.substring(12);
      } else if (line.startsWith('DSHDIR PATH ')) {
        resolvedPath = line.substring(12);
      } else if (line.startsWith('DSHDIR DIR ')) {
        names.add(line.substring(11));
      } else if (line == 'DSHDIR TRUNCATED') {
        truncated = true;
      } else if (line == 'DSHDIR DONE') {
        done = true;
      }
    }

    if (error == 'unreadable') {
      throw DshRemoteException(WorkspaceErrors.unreadable, 'directory unreadable', {'path': ?requested});
    }
    if (!done || resolvedPath == null || resolvedPath.isEmpty) {
      final detail = result.stderr.trim();
      throw DshTransportException(detail.isEmpty ? 'ssh directory list failed' : detail);
    }

    names.sort((a, b) {
      final cmp = a.toLowerCase().compareTo(b.toLowerCase());
      return cmp != 0 ? cmp : a.compareTo(b);
    });
    final entries = [
      for (final name in names)
        DirectoryEntry(name: name, path: _joinChild(resolvedPath, name), hidden: name.startsWith('.')),
    ];
    return DirectoryLevel(
      path: resolvedPath,
      home: home ?? '',
      crumbs: _crumbsOf(resolvedPath),
      entries: entries,
      truncated: truncated,
      canCreateDirectory: true,
    );
  }

  Future<String> createDirectory(String parent, String name) async {
    if (name.isEmpty ||
        name == '.' ||
        name == '..' ||
        name.contains('/') ||
        name.contains('\\') ||
        name.contains('\n')) {
      throw DshRemoteException(WorkspaceErrors.createFailed, 'invalid directory name', {'name': name});
    }
    final script =
        '''
P=${shQuote(parent)}
N=${shQuote(name)}
if [ ! -d "\$P" ] || ! cd -P -- "\$P" 2>/dev/null; then
  printf 'DSHDIR ERR unreadable\\n'
  exit 0
fi
if [ -e "\$N" ]; then
  printf 'DSHDIR ERR exists\\n'
  exit 0
fi
if ! mkdir -- "\$N" 2>/dev/null; then
  printf 'DSHDIR ERR create-failed\\n'
  exit 0
fi
if ! cd -P -- "\$N" 2>/dev/null; then
  printf 'DSHDIR ERR create-failed\\n'
  exit 0
fi
OUT="\$(pwd -P)"
if [ -n "\$USERPROFILE" ] && command -v cygpath >/dev/null 2>&1; then OUT="\$(cygpath -m "\$OUT")"; fi
printf 'DSHDIR CREATED %s\\n' "\$OUT"
''';

    final result = await _run(script);
    String? created;
    String? error;
    for (final raw in const LineSplitter().convert(result.stdout)) {
      final line = raw.endsWith('\r') ? raw.substring(0, raw.length - 1) : raw;
      if (line.startsWith('DSHDIR ERR ')) {
        error = line.substring(11).trim();
      } else if (line.startsWith('DSHDIR CREATED ')) {
        created = line.substring(15);
      }
    }
    switch (error) {
      case 'unreadable':
        throw DshRemoteException(WorkspaceErrors.unreadable, 'parent directory unreadable', {'path': parent});
      case 'exists':
        throw DshRemoteException(WorkspaceErrors.exists, 'directory already exists', {'path': parent, 'name': name});
      case 'create-failed':
        throw DshRemoteException(WorkspaceErrors.createFailed, 'could not create directory', {'path': parent});
    }
    if (created == null || created.isEmpty) {
      final detail = result.stderr.trim();
      throw DshTransportException(detail.isEmpty ? 'ssh create directory failed' : detail);
    }
    return created;
  }

  Future<RemoteExecResult> _run(String script) async {
    try {
      final shell = await _shell();
      const timeout = Duration(seconds: 15);
      if (shell is RemoteBootstrapShell) {
        return await shell.runBootstrap(script, timeout: timeout, login: false);
      }
      return await shell.run(script, timeout: timeout);
    } on DshException {
      rethrow;
    } catch (error) {
      throw DshTransportException('ssh directory browser: $error', error);
    }
  }

  static bool _isAbsolute(String path) => path.startsWith('/') || _windowsDrive.hasMatch(path);

  static String _joinChild(String parent, String child) {
    if (parent == '/' || _windowsRoot.hasMatch(parent)) return '$parent$child';
    return '$parent/$child';
  }

  static List<DirectoryEntry> _crumbsOf(String path) {
    if (_windowsDrive.hasMatch(path)) {
      final norm = path.replaceAll('\\', '/');
      final root = '${norm.substring(0, 2)}/';
      final rest = norm.substring(3);
      final crumbs = [DirectoryEntry(name: root, path: root)];
      var current = root;
      for (final seg in rest.split('/')) {
        if (seg.isEmpty) continue;
        current = current == root ? '$root$seg' : '$current/$seg';
        crumbs.add(DirectoryEntry(name: seg, path: current));
      }
      return crumbs;
    }
    if (!path.startsWith('/')) return [DirectoryEntry(name: path, path: path)];
    final crumbs = [const DirectoryEntry(name: '/', path: '/')];
    var current = '';
    for (final seg in path.split('/')) {
      if (seg.isEmpty) continue;
      current = '$current/$seg';
      crumbs.add(DirectoryEntry(name: seg, path: current));
    }
    return crumbs;
  }
}
