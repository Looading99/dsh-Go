import 'package:dsh_app/ui/onboarding/onboarding_flow.dart';
import 'package:dsh_app/ui/shell/root_gate.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fresh install goes directly to remote-host selection', () {
    expect(OnboardingStep.values, [OnboardingStep.remoteHost]);
    expect(initialOnboardingStep(hasRemoteHost: false), OnboardingStep.remoteHost);
    expect(initialOnboardingStep(hasRemoteHost: true), isNull);
  });
}
