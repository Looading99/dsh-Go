// A calm, theme-aware replacement for Flutter's red debug / blank grey release
// [ErrorWidget]. Uses only low-level widgets primitives with zero ancestor
// requirements so it can safely render anywhere in the tree, even above
// MaterialApp or inside tiny layout constraints.

import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/widgets.dart';

import '../../l10n/l10n.dart' show AppLocale;

/// Installs [FriendlyErrorWidget] as the global [ErrorWidget.builder].
void installFriendlyErrorWidget() {
  ErrorWidget.builder = (details) => FriendlyErrorWidget(details: details);
}

class FriendlyErrorWidget extends StatelessWidget {
  const FriendlyErrorWidget({super.key, required this.details, this.brightness});

  final FlutterErrorDetails details;

  /// Optional override for tests; defaults to the platform brightness.
  final Brightness? brightness;

  static String _safeSummary(FlutterErrorDetails details) {
    try {
      final line = details.exceptionAsString().replaceAll(RegExp(r'\s+'), ' ').trim();
      return line.length > 220 ? '${line.substring(0, 220)}…' : line;
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = (brightness ?? PlatformDispatcher.instance.platformBrightness) == Brightness.dark;
    final bg = dark ? const Color(0xFF1A1C22) : const Color(0xFFF3F4F7);
    final cardBg = dark ? const Color(0xFF23262F) : const Color(0xFFFFFFFF);
    final border = dark ? const Color(0x22FFFFFF) : const Color(0x18000000);
    final titleColor = dark ? const Color(0xFFE5E8F0) : const Color(0xFF1F242D);
    final bodyColor = dark ? const Color(0xFF9AA3B2) : const Color(0xFF5D6675);
    final accent = dark ? const Color(0xFFE0A95C) : const Color(0xFFB7791F);

    final english = AppLocale.usesEnglishFallback;
    final title = english ? 'Display error' : '此处界面显示异常';
    final hint = english
        ? 'Your conversation is safe. Switch pages or reopen the app to recover.'
        : '对话数据不受影响，切换页面或重开应用即可恢复。';
    final debugLine = kDebugMode ? _safeSummary(details) : '';

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: bg,
        child: ClipRect(
          child: LayoutBuilder(
            builder: (_, constraints) {
              // In tiny slots (e.g. an icon or single-line pill), render a quiet
              // muted surface rather than overflowing.
              if (constraints.maxWidth < 120 || constraints.maxHeight < 64) {
                return Center(
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: cardBg,
                      shape: BoxShape.circle,
                      border: Border.all(color: border),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '!',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1,
                        fontWeight: FontWeight.w600,
                        color: accent,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                );
              }
              final compact = constraints.maxHeight < 150;
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: compact ? 10 : 16),
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: const BorderRadius.all(Radius.circular(14)),
                        border: Border.all(color: border),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.16),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '!',
                                  style: TextStyle(
                                    fontSize: 12,
                                    height: 1,
                                    fontWeight: FontWeight.w700,
                                    color: accent,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.3,
                                    fontWeight: FontWeight.w600,
                                    color: titleColor,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (!compact) ...[
                            const SizedBox(height: 6),
                            Text(
                              hint,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.45,
                                fontWeight: FontWeight.w400,
                                color: bodyColor,
                                decoration: TextDecoration.none,
                              ),
                            ),
                            if (debugLine.isNotEmpty && constraints.maxHeight >= 200) ...[
                              const SizedBox(height: 8),
                              Text(
                                debugLine,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  height: 1.35,
                                  fontFamily: 'monospace',
                                  color: bodyColor.withValues(alpha: 0.85),
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
