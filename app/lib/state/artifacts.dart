// Chat artifacts: a turn's deliverables as the official Web client reads them
// (`@deepseek-ai/dsh-client-ui-deliverables`: `present` declarations at the
// end of a finished turn), and fallback rules for turns without them.

import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import 'chat_state.dart';

/// What sort of file an artifact is (icon, label, preview, MIME type).
enum ArtifactKind {
  image,
  pdf,
  document,
  spreadsheet,
  slides,
  archive,
  audio,
  video,
  web,
  markdown,
  text,
  other;

  String get label => switch (this) {
    image => appL10n.stateArtifactImage,
    pdf => 'PDF',
    document => appL10n.stateArtifactDocument,
    spreadsheet => appL10n.stateArtifactSheet,
    slides => appL10n.stateArtifactSlides,
    archive => appL10n.stateArtifactArchive,
    audio => appL10n.stateArtifactAudio,
    video => appL10n.stateArtifactVideo,
    web => appL10n.stateArtifactWeb,
    markdown => 'Markdown',
    text => appL10n.stateArtifactText,
    other => appL10n.stateArtifactFile,
  };
}

final _kinds = <String, ArtifactKind>{
  for (final e in ['png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp', 'heic', 'heif', 'avif', 'tif', 'tiff', 'ico', 'svg'])
    e: ArtifactKind.image,
  'pdf': ArtifactKind.pdf,
  for (final e in ['doc', 'docx', 'odt', 'rtf', 'pages', 'wps', 'epub']) e: ArtifactKind.document,
  for (final e in ['xls', 'xlsx', 'ods', 'csv', 'tsv', 'numbers', 'et']) e: ArtifactKind.spreadsheet,
  for (final e in ['ppt', 'pptx', 'odp', 'key', 'dps']) e: ArtifactKind.slides,
  for (final e in ['zip', 'tar', 'gz', 'tgz', 'bz2', 'xz', '7z', 'rar', 'zst', 'apk']) e: ArtifactKind.archive,
  for (final e in ['mp3', 'wav', 'm4a', 'aac', 'flac', 'ogg', 'opus', 'amr', 'mid', 'midi']) e: ArtifactKind.audio,
  for (final e in ['mp4', 'mov', 'webm', 'mkv', 'avi', 'm4v', '3gp']) e: ArtifactKind.video,
  for (final e in ['html', 'htm', 'mhtml']) e: ArtifactKind.web,
  for (final e in ['md', 'markdown']) e: ArtifactKind.markdown,
  for (final e in ['txt', 'log']) e: ArtifactKind.text,
};

/// Calendar / contact files count as made-for-the-user too.
const _otherArtifacts = {'ics', 'vcf'};

const _mimes = <String, String>{
  'png': 'image/png',
  'jpg': 'image/jpeg',
  'jpeg': 'image/jpeg',
  'gif': 'image/gif',
  'webp': 'image/webp',
  'bmp': 'image/bmp',
  'heic': 'image/heic',
  'heif': 'image/heif',
  'avif': 'image/avif',
  'tif': 'image/tiff',
  'tiff': 'image/tiff',
  'ico': 'image/x-icon',
  'svg': 'image/svg+xml',
  'pdf': 'application/pdf',
  'doc': 'application/msword',
  'docx': 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'odt': 'application/vnd.oasis.opendocument.text',
  'rtf': 'application/rtf',
  'epub': 'application/epub+zip',
  'xls': 'application/vnd.ms-excel',
  'xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'ods': 'application/vnd.oasis.opendocument.spreadsheet',
  'csv': 'text/csv',
  'tsv': 'text/tab-separated-values',
  'ppt': 'application/vnd.ms-powerpoint',
  'pptx': 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
  'odp': 'application/vnd.oasis.opendocument.presentation',
  'zip': 'application/zip',
  'gz': 'application/gzip',
  'tgz': 'application/gzip',
  'tar': 'application/x-tar',
  'bz2': 'application/x-bzip2',
  'xz': 'application/x-xz',
  '7z': 'application/x-7z-compressed',
  'rar': 'application/vnd.rar',
  'apk': 'application/vnd.android.package-archive',
  'mp3': 'audio/mpeg',
  'wav': 'audio/wav',
  'm4a': 'audio/mp4',
  'aac': 'audio/aac',
  'flac': 'audio/flac',
  'ogg': 'audio/ogg',
  'opus': 'audio/opus',
  'amr': 'audio/amr',
  'mid': 'audio/midi',
  'midi': 'audio/midi',
  'mp4': 'video/mp4',
  'mov': 'video/quicktime',
  'webm': 'video/webm',
  'mkv': 'video/x-matroska',
  'avi': 'video/x-msvideo',
  'm4v': 'video/x-m4v',
  '3gp': 'video/3gpp',
  'html': 'text/html',
  'htm': 'text/html',
  'md': 'text/markdown',
  'markdown': 'text/markdown',
  'txt': 'text/plain',
  'log': 'text/plain',
  'json': 'application/json',
  'xml': 'text/xml',
  'ics': 'text/calendar',
  'vcf': 'text/x-vcard',
};

String _extension(String path) {
  final name = baseName(path);
  final dot = name.lastIndexOf('.');
  return dot <= 0 ? '' : name.substring(dot + 1).toLowerCase();
}

/// Last path segment (`/` or `\` separated).
String baseName(String path) {
  final cut = path.lastIndexOf(RegExp(r'[/\\]'));
  return cut < 0 ? path : path.substring(cut + 1);
}

ArtifactKind artifactKindOf(String path) => _kinds[_extension(path)] ?? ArtifactKind.other;

/// MIME type from the extension; `application/octet-stream` when unknown.
String mimeTypeOf(String path) => _mimes[_extension(path)] ?? 'application/octet-stream';

/// Office formats the Host can convert to PDF for a preview
/// (`@deepseek-ai/dsh-office-to-pdf`).
bool isOfficePath(String path) => const {'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx'}.contains(_extension(path));

/// Whether a file the agent merely wrote or linked counts as made for the
/// user: documents, images, sheets, slides, archives, media, web pages.
/// Code, configuration, Markdown and plain text do not (the change card
/// already shows code; a README is not a deliverable).
bool isArtifactPath(String path) {
  final ext = _extension(path);
  if (_otherArtifacts.contains(ext)) return true;
  return switch (_kinds[ext]) {
    null || ArtifactKind.markdown || ArtifactKind.text || ArtifactKind.other => false,
    _ => true,
  };
}

/// Where the phone's shared storage shows up in the local engine.
const phoneStorageGuestPath = '/sdcard';

/// The folder the local engine's instructions send output files to.
const phoneOutputDir = '$phoneStorageGuestPath/Download/DSH-Go';

/// How an artifact was found.
enum ArtifactOrigin {
  /// Declared with the `present` tool (the official deliverables).
  delivered,

  /// Created this turn by `write` / `str_replace_editor create`.
  written,

  /// Linked from the turn's final reply, and named by its tool calls.
  linked,

  /// Appeared in `/sdcard/Download/DSH-Go` (or the old `DSH`) while the turn ran (local engine).
  phoneOutput,
}

/// One file the agent made for the user.
class Artifact {
  const Artifact({
    required this.path,
    required this.origin,
    required this.turn,
    this.description,
    this.seq,
    this.bytes,
    this.snapshotImage = false,
  });

  /// Absolute path in the Host's filesystem (as declared when it could not
  /// be resolved, e.g. a relative path without a known working directory).
  final String path;
  final ArtifactOrigin origin;
  final int turn;

  /// Chat previews keep the first successful read of this turn; workspace
  /// previews continue following the live file.
  final bool snapshotImage;

  Artifact withImageSnapshot() => kind != ArtifactKind.image || snapshotImage
      ? this
      : Artifact(
          path: path,
          origin: origin,
          turn: turn,
          description: description,
          seq: seq,
          bytes: bytes,
          snapshotImage: true,
        );

  /// The model's description (deliverables only).
  final String? description;

  /// The event that named it (declaration, tool result), when there is one.
  final int? seq;

  /// Size, when known up front (phone outputs).
  final int? bytes;

  String get name => baseName(path);
  ArtifactKind get kind => artifactKindOf(path);
  String get mimeType => mimeTypeOf(path);
  bool get delivered => origin == ArtifactOrigin.delivered;

  /// Already in the phone's public Downloads (nothing to save).
  bool get inPhoneDownloads => path.startsWith('$phoneStorageGuestPath/Download/');

  /// `PDF`, `表格 · XLSX`: the kind, plus the extension when it adds something.
  String get typeLabel {
    final ext = _extension(path).toUpperCase();
    final label = kind.label;
    if (ext.isEmpty) return label;
    if (label == ext || kind == ArtifactKind.other) return ext;
    return '$label · $ext';
  }
}

/// The artifacts of one finished turn, shown after its content.
class TurnArtifacts {
  const TurnArtifacts({required this.turn, required this.endSeq, required this.files});

  final int turn;

  /// The turn's `turn/end` (places the card, keys the row).
  final int endSeq;

  /// Deliverables when the turn declared any (then nothing else), else the
  /// files the fallback rules found.
  final List<Artifact> files;

  bool get delivered => files.isNotEmpty && files.first.delivered;
}

/// A file in the phone's output folder (`listOutputs`).
class PhoneOutput {
  const PhoneOutput({required this.path, required this.modified, this.bytes});

  /// Guest path (`/sdcard/Download/DSH-Go/…`).
  final String path;
  final DateTime modified;
  final int? bytes;
}

/// Markdown link destinations: `](<path with spaces>)` or `](path "title")`.
final _linkTarget = RegExp(r'\]\(\s*(?:<([^>\n]+)>|([^)\s]+))');
final _scheme = RegExp(r'^[A-Za-z][A-Za-z0-9+.-]*:');
final _drive = RegExp(r'^[A-Za-z]:[\\/]');
final _fileUriDrive = RegExp(r'^/[A-Za-z]:/');
final _ipv4OrNumeric = RegExp(r'^[\d.]+$');
final _controlChars = RegExp(r'[\x00-\x1f]');

/// File endings a bare `name.ext` link reads as a file by, even where the
/// ending is also a country's domain (`.md`, `.py`, `.rs`, `.sh`, `.pl`…).
const _fileEndings = {
  'md',
  'py',
  'rs',
  'sh',
  'pl',
  'pm',
  'so',
  'cc',
  'ps',
  'ml',
  'mk',
  'sv',
  'tf',
  'bz',
  'gz',
  'xz',
  'js',
  'ts',
  'go',
  'rb',
  'cs',
  'kt',
  'hs',
  'el',
  'ex',
  'fs',
  'jl',
  'db',
  'hh',
  'cp',
  'vb',
  'nb',
  'zip',
  'mov',
  'pro',
};

/// Endings of three letters or more that read as a website.
const _siteEndings = {
  'com',
  'net',
  'org',
  'edu',
  'gov',
  'mil',
  'int',
  'info',
  'biz',
  'dev',
  'app',
  'xyz',
  'top',
  'site',
  'online',
  'tech',
  'cloud',
  'page',
  'blog',
  'shop',
  'store',
  'art',
  'wiki',
  'news',
  'live',
  'life',
  'world',
  'today',
  'space',
  'website',
  'link',
  'club',
  'name',
  'mobi',
  'asia',
  'email',
  'studio',
  'design',
  'media',
  'network',
  'games',
  'chat',
  'fun',
  'icu',
  'vip',
  'ltd',
  'group',
  'global',
  'run',
  'codes',
  'tools',
  'software',
  'one',
  'plus',
  'social',
  'ink',
};

/// Common extensionless filenames that may appear bare with `:line` (e.g. `Makefile:5`),
/// kept distinct from URI schemes such as `tel:123` or `localhost:3000`.
const _bareExtensionlessFiles = {
  'makefile',
  'dockerfile',
  'readme',
  'license',
  'licence',
  'changelog',
  'authors',
  'notice',
  'gemfile',
  'podfile',
  'rakefile',
  'procfile',
  'vagrantfile',
  'justfile',
  'brewfile',
  'jenkinsfile',
};

final _hostLabel = RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$');
final _whitespace = RegExp(r'\s');
final _hostTerminator = RegExp('[/?#]');
final _alphaEnding = RegExp(r'^[a-z]{2,}$');

/// `example.com`, `www.example.com/docs`, `github.io` — a link target that
/// names a website without `https://` — as the https URL; null for
/// anything else, a file name like `notes.md` or `main.py` included.
Uri? bareDomainLinkOf(String url) {
  var target = url.trim();
  if (target.startsWith('<') && target.endsWith('>')) {
    target = target.substring(1, target.length - 1).trim();
  }
  if (target.isEmpty || target.contains(_whitespace)) return null;
  final uri = Uri.tryParse(target);
  if (uri == null || uri.hasScheme || uri.hasAuthority) return null;
  // The host as written: Uri drops a leading `./`, which makes it a path.
  final end = target.indexOf(_hostTerminator);
  final host = (end < 0 ? target : target.substring(0, end)).toLowerCase();
  final labels = host.split('.');
  if (labels.length < 2 || !labels.every(_hostLabel.hasMatch)) return null;
  final ending = labels.last;
  if (!_alphaEnding.hasMatch(ending) || _fileEndings.contains(ending)) return null;
  final site = ending.length == 2 || _siteEndings.contains(ending) || labels.first == 'www';
  return site ? Uri.tryParse('https://$target') : null;
}

/// Optional 1-based line/column location parsed from a Markdown file link.
class WorkspaceLinkLocation {
  const WorkspaceLinkLocation({required this.startLine, this.startColumn, this.endLine, this.endColumn});

  final int startLine;
  final int? startColumn;
  final int? endLine;
  final int? endColumn;

  @override
  bool operator ==(Object other) =>
      other is WorkspaceLinkLocation &&
      other.startLine == startLine &&
      other.startColumn == startColumn &&
      other.endLine == endLine &&
      other.endColumn == endColumn;

  @override
  int get hashCode => Object.hash(startLine, startColumn, endLine, endColumn);

  @override
  String toString() =>
      'WorkspaceLinkLocation($startLine${startColumn == null ? '' : ':$startColumn'}'
      '${endLine == null ? '' : '-$endLine${endColumn == null ? '' : ':$endColumn'}'})';
}

/// Resolved local workspace file path plus any optional line/column coordinate.
typedef WorkspaceLinkTarget = ({String path, WorkspaceLinkLocation? location});

// Trailing `:line`, `:line:col`, `:line-endLine`, `:line:col-endLine:endCol`
// (also allowing `:L42`, en-dash `–` including its URI-encoded `%E2%80%93`, and a trailing `:` from compiler output).
// Leading zeros (`:00`, `:05`) are rejected so POSIX timestamps like `12:30:00` stay intact.
final _colonLocationSuffix = RegExp(
  r':[Ll]?([1-9]\d*)(?::([1-9]\d*))?(?:(?:[-–]|%[Ee]2%80%93)[Ll]?([1-9]\d*)(?::([1-9]\d*))?)?:?$',
);

// MSBuild / compiler parenthetical suffix right after a file extension, e.g. `foo.cs(42,10)` or `foo.cs(42, 10)`.
final _parenLocationSuffix = RegExp(r'(?<=\.[A-Za-z][A-Za-z0-9]*)\(([1-9]\d*)(?:,(?: |%20)?([1-9]\d*))?\):?$');

// URI fragment locations: `#L42`, `#L42C3`, `#L42,3`, `#L42-L50`, `#L42C3-L50C9`, `#42`, `#42,3-50,9`.
final _hashLocationFragment = RegExp(
  r'^[Ll]?([1-9]\d*)(?:(?:[Cc]|,)([1-9]\d*))?(?:(?:[-–]|%[Ee]2%80%93)[Ll]?([1-9]\d*)(?:(?:[Cc]|,)([1-9]\d*))?)?$',
);

WorkspaceLinkLocation? _buildLocation(String? sLine, String? sCol, String? eLine, String? eCol) {
  final startLine = sLine == null ? null : int.tryParse(sLine);
  if (startLine == null) return null;
  final startColumn = sCol == null ? null : int.tryParse(sCol);
  if (sCol != null && startColumn == null) return null;
  final endLine = eLine == null ? null : int.tryParse(eLine);
  if (eLine != null && endLine == null) return null;
  final endColumn = eCol == null ? null : int.tryParse(eCol);
  if (eCol != null && endColumn == null) return null;
  if (endLine != null) {
    if (endLine < startLine) return null;
    if (endLine == startLine && startColumn != null && endColumn != null && endColumn < startColumn) return null;
  }
  return WorkspaceLinkLocation(
    startLine: startLine,
    startColumn: startColumn,
    endLine: endLine,
    endColumn: endColumn,
  );
}

WorkspaceLinkLocation? _parseHashLocation(String fragment) {
  final match = _hashLocationFragment.firstMatch(fragment);
  if (match == null) return null;
  return _buildLocation(match.group(1), match.group(2), match.group(3), match.group(4));
}

/// Strips a trailing `:line[:col][-endLine[:endCol]]` or `.ext(line[,col])` location
/// suffix from the final path segment only, leaving directories and Windows drive letters alone.
({String path, WorkspaceLinkLocation? location}) splitWorkspaceLinkLocationSuffix(String rawPath) {
  final sep = rawPath.lastIndexOf(RegExp(r'[/\\]'));
  final segment = sep < 0 ? rawPath : rawPath.substring(sep + 1);
  if (segment.isEmpty) return (path: rawPath, location: null);
  final colon = _colonLocationSuffix.firstMatch(segment);
  if (colon != null && colon.start > 0) {
    final location = _buildLocation(colon.group(1), colon.group(2), colon.group(3), colon.group(4));
    if (location != null) {
      return (path: rawPath.substring(0, sep + 1 + colon.start), location: location);
    }
  }
  final paren = _parenLocationSuffix.firstMatch(segment);
  if (paren != null && paren.start > 0) {
    final location = _buildLocation(paren.group(1), paren.group(2), null, null);
    if (location != null) {
      return (path: rawPath.substring(0, sep + 1 + paren.start), location: location);
    }
  }
  return (path: rawPath, location: null);
}

/// Whether a bare filename (no `/` or `\`) before `:line` looks like a local file
/// rather than a URI scheme (`tel:123`), `localhost:3000`, IPv4, or `example.com:8080`.
bool _looksLikeBareFilename(String name, {required bool allowSpaces}) {
  if (name.isEmpty || _controlChars.hasMatch(name)) return false;
  if (!allowSpaces && _whitespace.hasMatch(name)) return false;
  if (name.contains(':')) return false;
  if (name.contains('.')) {
    if (_ipv4OrNumeric.hasMatch(name)) return false;
    if (bareDomainLinkOf(name) != null) return false;
    return true;
  }
  return _bareExtensionlessFiles.contains(name.toLowerCase());
}

/// A local Markdown destination, shared by artifact cards and inline links.
/// Decode the URI path once; query strings, fragments and `:line` suffixes are not filenames.
String? resolveWorkspaceLink(String url, {String? baseDir}) =>
    resolveWorkspaceLinkTarget(url, baseDir: baseDir)?.path;

/// Resolves a local Markdown link destination into its workspace file path and optional
/// line/column location (from `#L...` fragments or trailing `:line[:col][-end]` suffixes).
WorkspaceLinkTarget? resolveWorkspaceLinkTarget(String url, {String? baseDir, bool? bracketedOverride}) {
  var target = url.trim();
  final bracketed = bracketedOverride ?? (target.startsWith('<') && target.endsWith('>'));
  if (bracketedOverride == null && bracketed) {
    target = target.substring(1, target.length - 1).trim();
  }
  // `C:/A/b.png` would parse as a URI with the scheme `c` (#1430).
  if (_drive.hasMatch(target)) return _driveTarget(target, decode: !bracketed, cwd: baseDir);
  if (target.isEmpty || target.startsWith('#') || target.startsWith('?') || target.startsWith('//')) return null;

  // Strip trailing `:line` / `.ext(line,col)` before Uri.tryParse for non-URI paths:
  // 1) bare filenames (`foo.dart:42`, `Makefile:5`) would otherwise parse as a URI scheme;
  // 2) `./foo.dart:42` would otherwise have `./` folded by Uri.tryParse and `:` encoded as `%3A`.
  WorkspaceLinkLocation? preParsedLocation;
  final hashIndex = target.indexOf('#');
  if (hashIndex < 0) {
    final queryIndex = target.indexOf('?');
    final pathPart = queryIndex < 0 ? target : target.substring(0, queryIndex);
    final queryPart = queryIndex < 0 ? '' : target.substring(queryIndex);
    final slashIndex = pathPart.indexOf('/');
    final colonIndex = pathPart.indexOf(':');
    final hasSchemePrefix = colonIndex >= 0 && (slashIndex < 0 || colonIndex < slashIndex);
    if (!hasSchemePrefix && slashIndex >= 0) {
      final split = splitWorkspaceLinkLocationSuffix(pathPart);
      if (split.location != null) {
        target = '${split.path}$queryPart';
        preParsedLocation = split.location;
      }
    } else if (slashIndex < 0 && !pathPart.contains(r'\')) {
      final split = splitWorkspaceLinkLocationSuffix(pathPart);
      if (split.location != null && _looksLikeBareFilename(split.path, allowSpaces: bracketed)) {
        target = '${split.path}$queryPart';
        preParsedLocation = split.location;
      }
    }
  }

  final uri = Uri.tryParse(target);
  if (uri == null) return null;
  final isFileScheme = uri.hasScheme && uri.scheme.toLowerCase() == 'file';
  if (uri.hasScheme) {
    if (!isFileScheme ||
        (uri.host.isNotEmpty && uri.host.toLowerCase() != 'localhost') ||
        uri.userInfo.isNotEmpty ||
        uri.hasPort) {
      return null;
    }
  } else if (uri.hasAuthority) {
    return null;
  }

  // Strip `:line` before percent-decoding (for `file://` URIs) so literal `%3A42` stays `:42`,
  // and skip colon stripping when a `#fragment` is present (e.g. `14:54:42-debug#L12`).
  var rawPath = uri.path;
  WorkspaceLinkLocation? location = preParsedLocation;
  if (uri.hasFragment) {
    location ??= _parseHashLocation(uri.fragment);
  } else if (location == null) {
    final split = splitWorkspaceLinkLocationSuffix(rawPath);
    rawPath = split.path;
    location = split.location;
  }

  final String decoded;
  try {
    decoded = Uri.decodeComponent(rawPath);
  } on FormatException {
    return null;
  }
  // `file:///C:/work/a.dart` decodes to `/C:/work/a.dart` (RFC 8089); strip the leading `/`.
  final path = isFileScheme && _fileUriDrive.hasMatch(decoded) ? decoded.substring(1) : decoded;
  // resolveSessionPath also accepts file:// input. Do not feed it a decoded
  // scheme and accidentally decode a literal percent escape a second time.
  if (path.isEmpty || (!_drive.hasMatch(path) && _scheme.hasMatch(path))) return null;
  if (!_drive.hasMatch(path) &&
      !path.startsWith('/') &&
      baseDir != null &&
      baseDir.isNotEmpty &&
      !baseDir.startsWith('/')) {
    return (path: '$baseDir/$path', location: location);
  }
  return (path: resolveSessionPath(path, cwd: baseDir), location: location);
}

/// A Windows drive path as a Markdown destination (`C:/A/b.png`): no query or fragment (a
/// Windows name can't hold `?`), and percent escapes decoded unless it was written in `<>`.
WorkspaceLinkTarget? _driveTarget(String target, {required bool decode, String? cwd}) {
  WorkspaceLinkLocation? location;
  var hasFragment = false;
  final hash = target.indexOf('#');
  if (hash >= 0) {
    hasFragment = true;
    location = _parseHashLocation(target.substring(hash + 1));
    target = target.substring(0, hash);
  }
  final query = target.indexOf('?');
  if (query >= 0) target = target.substring(0, query);
  if (!hasFragment && target.length > 3) {
    final split = splitWorkspaceLinkLocationSuffix(target.substring(3));
    if (split.location != null) {
      target = target.substring(0, 3) + split.path;
      location = split.location;
    }
  }
  if (decode) {
    try {
      target = Uri.decodeFull(target);
    } on ArgumentError {
      // Keep it as written.
    } on FormatException {
      return null;
    }
  }
  return (path: resolveSessionPath(target, cwd: cwd), location: location);
}

/// Code in a reply: fenced blocks (fences start a line; closed by one at least as long, or
/// running to the end), and inline spans.
final _code = RegExp(r'^ {0,3}(`{3,}|~{3,})[\s\S]*?(?:^ {0,3}\1|(?![\s\S]))|`[^`\n]*`', multiLine: true);

/// Local file paths a reply links to (`[a](<out/a.pdf>)`, `![b](chart.png)`),
/// in order, resolved against [cwd]; web links and anchors dropped, and links shown as
/// examples in code ignored (#1432).
List<String> linkedPaths(String text, {String? cwd}) {
  if (!text.contains('](')) return [];
  final out = <String>{};
  for (final match in _linkTarget.allMatches(text.replaceAll(_code, ' '))) {
    final target = (match.group(1) ?? match.group(2) ?? '').trim();
    final path = resolveWorkspaceLinkTarget(target, baseDir: cwd, bracketedOverride: match.group(1) != null)?.path;
    if (path != null) out.add(path);
  }
  return out.toList();
}

class _TurnScan {
  final calls = <String, ToolCallEvent>{};
  final results = <ToolResultEvent>[];
  final written = <(String, int)>[];
  String? reply;

  /// Whether a call's arguments or a successful result names [name]
  /// (checked only for the few files a reply links to).
  bool names(String name) =>
      calls.values.any((c) => c.arguments.contains(name)) || results.any((r) => r.message.text.contains(name));
}

/// Per finished turn: its deliverables, or else
/// - files it created with `write` / `str_replace_editor create`,
/// - files its final reply links to that its tool calls or results name
///   (the official prompt asks the model to link files it mentions),
/// - files that appeared in [phoneOutputDir] while it ran ([phoneOutputs]),
/// kept only when [isArtifactPath] (phone outputs: always). Turns still
/// running, or whose `turn/start` is not loaded, get nothing. Sorted by
/// `turn/end`.
List<TurnArtifacts> deriveArtifacts({
  required Iterable<SessionLogEvent> events,
  required List<TurnTrace> turns,
  String? cwd,
  List<PhoneOutput> phoneOutputs = const [],
}) {
  final finished = <int, TurnTrace>{
    for (final trace in turns)
      if (!trace.running && trace.endSeq != null) trace.turn: trace,
  };
  if (finished.isEmpty) return const [];
  final scans = <int, _TurnScan>{};
  for (final event in events) {
    switch (event) {
      case ToolCallEvent(:final turn, :final callId):
        if (!finished.containsKey(turn)) break;
        final scan = scans[turn] ??= _TurnScan();
        scan.calls[callId] = event;
      case ToolResultEvent(:final turn):
        if (!finished.containsKey(turn) || event.isError) break;
        final scan = scans[turn] ??= _TurnScan();
        scan.results.add(event);
        final call = scan.calls[event.callId];
        if (call == null) break;
        final created = _createdPath(call, event.meta, cwd);
        if (created != null) scan.written.add((created, event.seq));
      case AssistantMessageEvent(:final turn, :final message):
        if (!finished.containsKey(turn)) break;
        final text = message.text;
        if (text.trim().isNotEmpty) {
          (scans[turn] ??= _TurnScan()).reply = text;
        }
      default:
        break;
    }
  }
  final delivered = presentedByTurn(events);
  final outputs = [...phoneOutputs]..sort((a, b) => a.modified.compareTo(b.modified));

  final out = <TurnArtifacts>[];
  for (final trace in finished.values) {
    final turn = trace.turn;
    final files = <String, Artifact>{};
    final declared = delivered[turn];
    if (declared != null) {
      for (final file in declared) {
        final path = resolveSessionPath(file.path, cwd: cwd);
        files[path] = Artifact(
          path: path,
          origin: ArtifactOrigin.delivered,
          turn: turn,
          description: file.description?.trim().isEmpty ?? true ? null : file.description!.trim(),
          seq: file.seq,
        );
      }
    } else {
      final scan = scans[turn];
      if (scan != null) {
        for (final (path, seq) in scan.written) {
          if (!isArtifactPath(path)) continue;
          files.putIfAbsent(path, () => Artifact(path: path, origin: ArtifactOrigin.written, turn: turn, seq: seq));
        }
        final reply = scan.reply;
        if (reply != null) {
          for (final path in linkedPaths(reply, cwd: cwd)) {
            if (!isArtifactPath(path) || !scan.names(baseName(path))) {
              continue;
            }
            files.putIfAbsent(path, () => Artifact(path: path, origin: ArtifactOrigin.linked, turn: turn));
          }
        }
      }
      final from = trace.start.subtract(const Duration(seconds: 1));
      final to = (trace.end ?? trace.start).add(const Duration(seconds: 2));
      for (final output in outputs) {
        if (output.modified.isBefore(from) || output.modified.isAfter(to)) {
          continue;
        }
        files.putIfAbsent(
          output.path,
          () => Artifact(path: output.path, origin: ArtifactOrigin.phoneOutput, turn: turn, bytes: output.bytes),
        );
      }
    }
    if (files.isEmpty) continue;
    out.add(TurnArtifacts(turn: turn, endSeq: trace.endSeq!, files: List.unmodifiable(files.values)));
  }
  out.sort((a, b) => a.endSeq.compareTo(b.endSeq));
  return List.unmodifiable(out);
}

/// Reuses finished turns without rejoining their replies or scanning their links.
/// Raw event identities also invalidate late declarations and replaced history;
/// a reused [TurnTrace] alone does not cover those changes.
class SessionArtifactsCache {
  var _turns = <TurnTrace, ({List<SessionLogEvent> events, TurnArtifacts? artifacts})>{};
  String? _cwd;
  List<PhoneOutput>? _outputs;

  // Incremental index over a [SessionLogView] across strictly appended events.
  SessionLogView? _logView;
  int _logEpoch = -1;
  int? _lastSeq;
  final Map<int, List<SessionLogEvent>> _eventsByTurn = {};
  List<TurnTrace> _lastFinished = const [];
  List<TurnArtifacts> _lastResult = const [];

  static int? _artifactTurn(SessionLogEvent event) => switch (event) {
    ToolCallEvent(:final turn) || ToolResultEvent(:final turn) || AssistantMessageEvent(:final turn) => turn,
    _ when event.type == presentedEventType => switch (event.data['turn']) {
      final int turn => turn,
      final num turn when turn.isFinite && turn == turn.roundToDouble() => turn.toInt(),
      _ => null,
    },
    _ => null,
  };

  List<TurnArtifacts> derive({
    required Iterable<SessionLogEvent> events,
    required List<TurnTrace> turns,
    String? cwd,
    List<PhoneOutput> phoneOutputs = const [],
  }) {
    final configChanged = _cwd != cwd || !identical(_outputs, phoneOutputs);
    if (configChanged) {
      _turns.clear();
      _lastFinished = const [];
      _lastResult = const [];
    }
    _cwd = cwd;
    _outputs = phoneOutputs;

    if (events is SessionLogView) {
      return _deriveIncremental(events, turns, cwd: cwd, phoneOutputs: phoneOutputs, configChanged: configChanged);
    }

    _logView = null;
    _logEpoch = -1;
    _lastSeq = null;
    _eventsByTurn.clear();
    _lastFinished = const [];
    _lastResult = const [];

    final finished = <int, TurnTrace>{
      for (final trace in turns)
        if (!trace.running && trace.endSeq != null) trace.turn: trace,
    };
    if (finished.isEmpty) {
      _turns.clear();
      return const [];
    }
    final byTurn = {for (final turn in finished.keys) turn: <SessionLogEvent>[]};
    for (final event in events) {
      final turn = _artifactTurn(event);
      if (turn != null) byTurn[turn]?.add(event);
    }
    return _finishDerive(finished, byTurn, cwd: cwd, phoneOutputs: phoneOutputs, verifyEvents: true);
  }

  List<TurnArtifacts> _deriveIncremental(
    SessionLogView events,
    List<TurnTrace> turns, {
    required String? cwd,
    required List<PhoneOutput> phoneOutputs,
    required bool configChanged,
  }) {
    final reset = !identical(_logView, events) || _logEpoch != events.epoch;
    Set<int>? touchedTurns;
    if (reset) {
      _eventsByTurn.clear();
      _lastSeq = null;
      for (final event in events) {
        _lastSeq = event.seq;
        final turn = _artifactTurn(event);
        if (turn != null) (_eventsByTurn[turn] ??= []).add(event);
      }
      _logView = events;
      _logEpoch = events.epoch;
    } else {
      final tail = _lastSeq == null ? events : events.eventsAfter(_lastSeq!);
      for (final event in tail) {
        _lastSeq = event.seq;
        final turn = _artifactTurn(event);
        if (turn != null) {
          (_eventsByTurn[turn] ??= []).add(event);
          (touchedTurns ??= <int>{}).add(turn);
        }
      }
      // Fast path: same log epoch, same config, same finished traces, and none
      // of those finished turns received any new artifact-relevant event.
      if (!configChanged) {
        var same = true;
        var fi = 0;
        for (final trace in turns) {
          if (trace.running || trace.endSeq == null) continue;
          if (fi >= _lastFinished.length ||
              !identical(_lastFinished[fi], trace) ||
              (touchedTurns != null && touchedTurns.contains(trace.turn))) {
            same = false;
            break;
          }
          fi++;
        }
        if (same && fi == _lastFinished.length) return _lastResult;
      }
    }

    final finished = <int, TurnTrace>{
      for (final trace in turns)
        if (!trace.running && trace.endSeq != null) trace.turn: trace,
    };
    if (finished.isEmpty) {
      _turns.clear();
      _lastFinished = const [];
      return _lastResult = const [];
    }
    final result = _finishDerive(
      finished,
      _eventsByTurn,
      cwd: cwd,
      phoneOutputs: phoneOutputs,
      verifyEvents: reset,
      touchedTurns: touchedTurns,
    );
    _lastFinished = List<TurnTrace>.of(finished.values, growable: false);
    return _lastResult = result;
  }

  List<TurnArtifacts> _finishDerive(
    Map<int, TurnTrace> finished,
    Map<int, List<SessionLogEvent>> byTurn, {
    required String? cwd,
    required List<PhoneOutput> phoneOutputs,
    required bool verifyEvents,
    Set<int>? touchedTurns,
  }) {
    final next = <TurnTrace, ({List<SessionLogEvent> events, TurnArtifacts? artifacts})>{};
    final missing = <TurnTrace>[];
    for (final trace in finished.values) {
      final cached = _turns[trace];
      final turnEvents = byTurn[trace.turn] ?? const <SessionLogEvent>[];
      final reusable =
          cached != null &&
          (verifyEvents
              ? listEquals(cached.events, turnEvents)
              : (touchedTurns == null || !touchedTurns.contains(trace.turn)));
      if (reusable) {
        next[trace] = cached;
      } else {
        missing.add(trace);
      }
    }
    if (missing.isNotEmpty) {
      final derived = {
        for (final group in deriveArtifacts(
          events: missing.expand((trace) => byTurn[trace.turn] ?? const <SessionLogEvent>[]),
          turns: missing,
          cwd: cwd,
          phoneOutputs: phoneOutputs,
        ))
          group.turn: group,
      };
      for (final trace in missing) {
        final turnEvents = byTurn[trace.turn];
        next[trace] = (
          events: turnEvents == null || turnEvents.isEmpty
              ? const <SessionLogEvent>[]
              : List<SessionLogEvent>.of(turnEvents, growable: false),
          artifacts: derived[trace.turn],
        );
      }
    }
    _turns = next;
    // Labels are dynamic getters, so cached files still follow appL10n.
    final out = <TurnArtifacts>[for (final trace in finished.values) ?next[trace]!.artifacts]
      ..sort((a, b) => a.endSeq.compareTo(b.endSeq));
    return List.unmodifiable(out);
  }
}

/// The file a successful `write` / `str_replace_editor create` created
/// (null for edits, overwrites and other tools). The result's absolute
/// `meta.path` wins over the argument, as in the official client.
String? _createdPath(ToolCallEvent call, Object? meta, String? cwd) {
  // Runs for every tool call on each event: decide before decoding arguments.
  Map<String, Object?>? args;
  switch (call.name) {
    case 'write':
      if (meta is! Map || meta['operation'] != 'create') return null;
    case 'str_replace_editor':
      args = call.decodedArguments;
      if (args?['command'] != 'create') return null;
    default:
      return null;
  }
  final recorded = meta is Map ? meta['path'] : null;
  if (recorded is String && recorded.startsWith('/')) {
    return resolveSessionPath(recorded);
  }
  args ??= call.decodedArguments;
  final argument = args?['file_path'] ?? args?['path'];
  if (argument is! String || argument.trim().isEmpty) return null;
  return resolveSessionPath(argument, cwd: cwd);
}

// -----------------------------------------------------------------------------
// Providers

/// The native side of artifacts (`files/FilesPlugin.kt`).
class FilesChannel {
  const FilesChannel([this.channel = const MethodChannel('dsh/files')]);

  final MethodChannel channel;

  /// Android and iOS. Only call in response to an explicit image paste.
  Future<Uint8List?> pasteImage(int maxBytes) => channel.invokeMethod<Uint8List>('pasteImage', {'maxBytes': maxBytes});

  /// Android path of a local-engine file; null when it is not there.
  Future<String?> resolveGuest(String path) => channel.invokeMethod<String>('resolveGuest', {'path': path});

  /// Files under [phoneOutputDir] and the old `Download/DSH` (empty without phone
  /// storage access).
  Future<List<PhoneOutput>> listOutputs({int depth = 3}) async {
    final raw = await channel.invokeListMethod<Object?>('listOutputs', {'depth': depth}) ?? const [];
    return [
      for (final entry in raw)
        if (entry is Map && entry['path'] is String)
          PhoneOutput(
            path: entry['path'] as String,
            bytes: (entry['bytes'] as num?)?.toInt(),
            modified: DateTime.fromMillisecondsSinceEpoch((entry['modified'] as num?)?.toInt() ?? 0),
          ),
    ];
  }

  /// Opens an Android file with the app that handles [mime] ([chooser]: let
  /// the person pick one).
  Future<void> open(String hostPath, {required String name, required String mime, bool chooser = false}) =>
      channel.invokeMethod<void>('open', {'path': hostPath, 'name': name, 'mime': mime, 'chooser': chooser});

  /// Copies an Android file into the public Downloads (`Download/DSH-Go`);
  /// returns where it landed (`Download/DSH-Go/report.pdf`). On HarmonyOS the
  /// system's save window asks where: see [savedInChosenPlace] and
  /// [saveWindowDismissed].
  Future<String> saveToDownloads(String hostPath, {required String name, required String mime}) async =>
      await channel.invokeMethod<String>('saveToDownloads', {'path': hostPath, 'name': name, 'mime': mime}) ??
      'Download/DSH-Go/$name';

  /// Page sizes (PDF points) of a PDF on this phone.
  Future<List<({int width, int height})>> pdfInfo(String hostPath) async {
    final raw = await channel.invokeListMethod<Object?>('pdfInfo', {'path': hostPath}) ?? const [];
    return [
      for (final page in raw)
        if (page is Map) (width: (page['width'] as num?)?.toInt() ?? 1, height: (page['height'] as num?)?.toInt() ?? 1),
    ];
  }

  /// One PDF page as PNG, [width] pixels wide.
  Future<Uint8List> pdfPage(String hostPath, int page, int width) async =>
      await channel.invokeMethod<Uint8List>('pdfPage', {'path': hostPath, 'page': page, 'width': width}) ??
      Uint8List(0);

  /// Lets go of the open PDF.
  Future<void> pdfClose() => channel.invokeMethod<void>('pdfClose');
}

final filesChannelProvider = Provider<FilesChannel>((ref) => const FilesChannel());

/// Whether [where], from [FilesChannel.saveToDownloads], is the URI the system's
/// save window answered with (HarmonyOS): the person chose the place, and a
/// `file://…` means nothing to read, so a note only says it's saved.
bool savedInChosenPlace(String where) => where.contains('://');

/// Whether [error], from [FilesChannel.saveToDownloads], is the person backing
/// out of the system's save window (HarmonyOS): nothing saved and nothing wrong,
/// so nothing to say. Android has no such window and never answers this.
bool saveWindowDismissed(Object error) => error is PlatformException && error.code == 'cancelled';

/// The local engine's output folder ([phoneOutputDir]); empty unless the
/// engine is on this phone with "访问手机文件" on (on HarmonyOS the folder is in
/// the app's own files and needs no such access). Scanned when first needed and
/// again whenever a turn ends ([refresh]).
class PhoneOutputsController extends Notifier<List<PhoneOutput>> {
  bool _enabled = false;

  @override
  List<PhoneOutput> build() {
    // The on-device engine's output folder is gone; nothing to scan locally.
    _enabled = false;
    return const [];
  }

  Future<void> refresh() async {
    if (!_enabled) return;
    try {
      final files = await ref.read(filesChannelProvider).listOutputs();
      if (!ref.mounted || !_enabled) return;
      if (_same(files, state)) return;
      state = List.unmodifiable(files);
    } catch (_) {
      // No channel (tests) or no access: nothing to add.
    }
  }

  static bool _same(List<PhoneOutput> a, List<PhoneOutput> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].path != b[i].path || a[i].modified != b[i].modified || a[i].bytes != b[i].bytes) {
        return false;
      }
    }
    return true;
  }
}

final phoneOutputsProvider = NotifierProvider<PhoneOutputsController, List<PhoneOutput>>(PhoneOutputsController.new);

final _sessionArtifactsCacheProvider = Provider.autoDispose.family<SessionArtifactsCache, String>(
  (ref, sessionId) => SessionArtifactsCache(),
);

/// Every finished turn's artifacts in one session ([deriveArtifacts]).
final sessionArtifactsProvider = Provider.autoDispose.family<List<TurnArtifacts>, String>((ref, sessionId) {
  final turns = ref.watch(chatProvider(sessionId).select((s) => s.turns));
  ref.listen(chatProvider(sessionId).select((s) => s.running), (was, running) {
    if (was == true && !running) {
      unawaited(ref.read(phoneOutputsProvider.notifier).refresh());
    }
  });
  final outputs = ref.watch(phoneOutputsProvider);
  final chat = ref.read(chatProvider(sessionId).notifier);
  return ref
      .watch(_sessionArtifactsCacheProvider(sessionId))
      .derive(events: chat.events, turns: turns, cwd: chat.header?.cwd, phoneOutputs: outputs);
});
