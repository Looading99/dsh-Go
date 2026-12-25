import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../theme/app_icons.dart';
import 'official_channels_page.dart';
import 'onboarding_scaffold.dart';
import 'welcome_page.dart';

/// First-run pages. The app only drives remote hosts (SSH / DSH Remote / paired
/// computer): this phone has no engine of its own, so the only setup question
/// is which remote host to connect to. Its picker is [RemoteScreen], opened by
/// the root gate through [onChooseHost].
enum OnboardingStep { welcome, officialChannels, remoteHost }

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({
    super.key,
    required this.step,
    required this.onWelcomeDone,
    required this.onOfficialChannelsDone,
    required this.onChooseHost,
  });

  final OnboardingStep step;
  final VoidCallback onWelcomeDone;
  final VoidCallback onOfficialChannelsDone;
  final VoidCallback onChooseHost;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  @override
  Widget build(BuildContext context) {
    final step = widget.step;
    final Widget page = switch (step) {
      OnboardingStep.welcome => WelcomePage(onStart: widget.onWelcomeDone),
      OnboardingStep.officialChannels => OfficialChannelsPage(onContinue: widget.onOfficialChannelsDone),
      OnboardingStep.remoteHost => _RemoteHostStep(onConnect: widget.onChooseHost),
    };
    return OnboardingSwitcher(child: KeyedSubtree(key: ValueKey(step), child: page));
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
        OnboardingHeader(
          icon: AppIcons.computer,
          title: l10n.commonRemoteHost,
          message: l10n.remoteHostsIntro,
        ),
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
