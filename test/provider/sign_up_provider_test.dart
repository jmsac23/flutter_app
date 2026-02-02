import 'package:flutter_app/features/auth/sign_up/provider/sign_up_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SignUpProvider provider;

  setUp(() {
    provider = SignUpProvider();
  });

  test('email validation works', () {
    provider.setEmail('invalid');
    provider.submit();

    expect(provider.showError, true);

    provider.setEmail('test@example.com');

    expect(provider.showError, false);
    expect(provider.canSubmit, true);
  });
}
