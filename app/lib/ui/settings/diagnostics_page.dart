// SPDX-FileCopyrightText: 2026 CikeSeven
// SPDX-License-Identifier: MIT
// See THIRD_PARTY_NOTICES.md.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../../diagnostics/redact.dart';
import '../../state/app_info.dart';
import '../../state/connection_state.dart';
import '../../state/hosts_state.dart';
import '../../state/settings_state.dart';
import '../common/brief_notice.dart';
import '../common/list_page_row.dart';
import '../shell/page_frame.dart';
import '../theme/app_icons.dart';
import 'diagnostics_export_card.dart';
import 'settings_widgets.dart';

/// Self-service diagnostics for the remote-only app: who the app is talking to
/// and how the link is doing, plus an export bundle with every secret redacted.
/// The on-device engine's status, logs and crash records no longer exist.
class DiagnosticsPage extends ConsumerWidget {
  const DiagnosticsPage({super.key});

  static Map<String, Object?> report({
    required AppSettings settings,
    required String connection,
    required String host,
  }) => {
    'app': AppInfo.version,
    'host': host,
    'connection': connection,
    'settings': {
      'hasApiKey': settings.hasApiKey,
      'themeMode': settings.themeMode.name,
      'autoApproveCommands': settings.autoApproveCommands,
      'foldCompletedTurns': settings.foldCompletedTurns,
    },
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(settingsProvider);
    final host = ref.watch(activeHostProvider);
    final hostName = ref.watch(hostNameProvider(host)) ?? hostLabel(host.kind, null);
    final conn = ref.watch(activeConnectionProvider);
    final connection = switch (conn) {
      AsyncData(:final value) => value == null ? l10n.commonNotConnected : l10n.pluginsConnectedHost(value.label),
      AsyncError(:final error) => l10n.pluginsConnectionError('$error'),
      _ => l10n.pluginsConnecting,
    };
    Future<void> copyReport() async {
      final json = const JsonEncoder.withIndent('  ').convert(
        redactJson(report(settings: settings, connection: connection, host: hostName)),
      );
      await Clipboard.setData(ClipboardData(text: json));
      if (context.mounted) showBriefNotice(context, l10n.pluginsDiagnosticsCopied);
    }

    return AppPage.list(
      title: l10n.pluginsDiagnostics,
      subtitle: Text(l10n.pluginsDiagnosticsDescription),
      children: [
        SettingsSection(
          title: l10n.pluginsConnection,
          children: [
            InfoRow(label: l10n.commonStatus, value: connection),
            InfoRow(label: l10n.commonRemoteHost, value: hostName),
            InfoRow(label: 'App', value: AppInfo.version, mono: true),
            InfoRow(label: 'API Key', value: settings.hasApiKey ? l10n.pluginsConfigured : l10n.commonNotSet),
          ],
        ),
        DiagnosticsExportCard(
          title: l10n.pluginsExport,
          extra: [
            ListPageRow(
              icon: AppIcons.copy,
              title: l10n.pluginsCopyDiagnostics,
              subtitle: l10n.pluginsDiagnosticsContents,
              onTap: copyReport,
            ),
          ],
        ),
        const DiagnosticsBundleNote(),
      ],
    );
  }
}
