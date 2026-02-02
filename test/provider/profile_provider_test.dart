import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProfileProvider provider;

  setUp(() {
    provider = ProfileProvider();
  });

  test('username validation rules', () {
    provider.setUsername('Test1!');

    expect(provider.hasMinLength, false);

    provider.setUsername('TestUser1!');

    expect(provider.isUsernameValid, true);
  });

  test('step navigation works', () {
    expect(provider.currentStep, 0);

    provider.nextStep();
    expect(provider.currentStep, 1);

    provider.previousStep();
    expect(provider.currentStep, 0);
  });
}
