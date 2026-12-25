import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/theme.dart';

/// Shared frame for the first-run and access pages: backdrop, safe area, a 440dp
/// reading column centred on tablets, and a column that fills the screen but
/// scrolls when the keyboard (or a large font scale) needs more room.
///
/// A fixed 56dp top row holds an optional back button 12 in from the left.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({super.key, required this.children, this.leading});

  /// Laid out in a full-height column; use [Spacer]s to distribute space.
  final List<Widget> children;

  /// Optional widget pinned at the top-left (the back button).
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dshSystemOverlay(theme.brightness),
      child: AppBackdrop(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            // Width is capped *outside* IntrinsicHeight: intrinsic heights are
            // measured at the incoming width, and measuring wrapped text at the
            // full tablet width would under-estimate the column and overflow.
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: [
                    // Fixed above the scrolling content, like a page's top bar:
                    // the back key 12 in from the left.
                    SizedBox(
                      height: 56,
                      width: double.infinity,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [if (leading case final leading?) Positioned(left: 12, child: leading)],
                      ),
                    ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) => SingleChildScrollView(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(minHeight: constraints.maxHeight),
                            child: IntrinsicHeight(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
                                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Cross-fade between first-run pages with a short horizontal drift: forward,
/// the new page comes from the right and the old one leaves left; back, the
/// other way. Each child needs its own key.
class OnboardingSwitcher extends StatelessWidget {
  const OnboardingSwitcher({super.key, required this.child, this.forward = true});

  final Widget child;
  final bool forward;

  static const _drift = 24.0;

  @override
  Widget build(BuildContext context) {
    final current = child.key;
    return AnimatedSwitcher(
      duration: AppMotion.of(context, AppMotion.page),
      switchInCurve: AppMotion.enter,
      switchOutCurve: AppMotion.exit,
      transitionBuilder: (child, animation) {
        // The outgoing page's animation runs 1 → 0, so "from" is where it goes.
        final incoming = child.key == current;
        final from = (incoming == forward ? 1 : -1) * _drift;
        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) => Transform.translate(
            offset: Offset(from * (1 - animation.value), 0),
            child: Opacity(opacity: animation.value, alwaysIncludeSemantics: incoming, child: child),
          ),
          child: child,
        );
      },
      child: child,
    );
  }
}

/// Top of a first-run form step: a soft icon tile, the title, one short line.
class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.iconBackground,
    this.iconColor,
  });

  final IconData icon;
  final String title;
  final String? message;
  final Color? iconBackground;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: ShapeDecoration(
            color: iconBackground ?? scheme.primaryContainer,
            shape: Squircle.border(AppShape.md),
          ),
          child: SizedBox.square(
            dimension: 52,
            child: Icon(icon, size: 26, color: iconColor ?? scheme.onPrimaryContainer),
          ),
        ),
        const SizedBox(height: 22),
        Text(title, style: theme.textTheme.headlineMedium),
        if (message case final message?) ...[
          const SizedBox(height: 6),
          Text(message, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
        ],
      ],
    );
  }
}

/// One plain fact on a first-run step: a 20dp line icon and a short line.
class OnboardingFact extends StatelessWidget {
  const OnboardingFact({super.key, required this.icon, required this.text, this.color});

  final IconData icon;
  final String text;

  /// Icon and text in one colour (a warning); null: the usual pair.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color ?? theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 14),
          Expanded(
            child: Text(text, style: theme.textTheme.bodyMedium?.copyWith(color: color)),
          ),
        ],
      ),
    );
  }
}
