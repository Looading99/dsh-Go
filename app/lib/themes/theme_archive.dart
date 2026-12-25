// Archive gates shared by theme pack validation: a bounded ZIP directory,
// strictly decoded UTF-8 JSON, and a complete PNG check.

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:image/image.dart' as image;

import 'theme_name_alias.dart';

part 'theme_archive_zip.dart';
part 'theme_archive_json.dart';
part 'theme_archive_png.dart';

const themeArchiveByteCap = 67108864;
const themeArchiveExpandedCap = 67108864;
const themeArchiveEntryCap = 256;
const themeArchiveJsonCap = 262144;
const themeArchiveJsonDepthCap = 64;
const themeArchivePngByteCap = 8388608;
const themeArchivePngSideCap = 4096;
const themeArchivePngDecodedCap = 16777216;
const themeArchivePngMetadataChunkCap = 1048576;
const themeArchivePngMetadataTotalCap = 67108864;

class ThemeArchiveException implements Exception {
  const ThemeArchiveException(this.code, [this.path]);
  final String code;
  final String? path;

  @override
  String toString() => 'ThemeArchiveException($code${path == null ? '' : ': $path'})';
}

void _require(bool condition, String code, [String? path]) {
  if (!condition) throw ThemeArchiveException(code, path);
}
