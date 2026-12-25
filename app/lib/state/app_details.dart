import 'package:flutter/services.dart';

/// The installed package version supplied by Android's PackageManager.
class AppDetails {
  const AppDetails({this.versionName, this.versionCode = 0});

  final String? versionName;
  final int versionCode;
}

/// MethodChannel `dsh/app_info`; absent native implementations report no facts.
class AppDetailsChannel {
  const AppDetailsChannel([this.channel = const MethodChannel('dsh/app_info')]);

  final MethodChannel channel;

  Future<AppDetails> read() async {
    try {
      final map = await channel.invokeMapMethod<String, Object?>('version') ?? const {};
      final name = map['versionName'];
      final code = map['versionCode'];
      return AppDetails(
        versionName: name is String ? name : null,
        versionCode: code is num ? code.toInt() : 0,
      );
    } on MissingPluginException {
      return const AppDetails();
    } on PlatformException {
      return const AppDetails();
    }
  }
}
