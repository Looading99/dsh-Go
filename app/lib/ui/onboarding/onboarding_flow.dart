import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_icons.dart';
import 'onboarding_scaffold.dart';

/// The remote-only first-run step: the app has no engine of its own, so its
/// only setup question is which remote host runs DSH. Its picker is
/// [RemoteScreen], opened by the root gate through [onChooseHost].
enum OnboardingStep { remoteHost }

class OnboardingFlow extends StatelessWidget {
  const OnboardingFlow({super.key, required this.step, required this.onChooseHost});

  final OnboardingStep step;
  final VoidCallback onChooseHost;

  @override
  Widget build(BuildContext context) {
    final page = switch (step) {
      OnboardingStep.remoteHost => _RemoteHostStep(onConnect: onChooseHost),
    };
    return OnboardingSwitcher(
      child: KeyedSubtree(key: ValueKey(step), child: page),
    );
  }
}

/// First run's only setup question: which remote host runs DSH.
class _RemoteHostStep extends StatelessWidget {
  const _RemoteHostStep({required this.onConnect});

  final VoidCallback onConnect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return OnboardingScaffold(
      children: [
        const Spacer(),
        OnboardingHeader(icon: AppIcons.computer, title: l10n.commonRemoteHost, message: l10n.remoteHostsIntro),
        const SizedBox(height: 20),
        OnboardingFact(icon: AppIcons.sshHost, text: l10n.remoteSshDirect),
        OnboardingFact(icon: AppIcons.computer, text: l10n.computerScanConnectSubtitle),
        const Spacer(flex: 2),
        const SizedBox(height: 24),
        FilledButton(
          key: const ValueKey('onboarding-connect-remote'),
          onPressed: onConnect,
          child: Text(l10n.remoteConnectComputer),
        ),
      ],
    );
  }
}
