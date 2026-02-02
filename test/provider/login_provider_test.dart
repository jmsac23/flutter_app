import 'package:flutter_app/features/auth/login/provider/login_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../mocks/mock_login_api_service.dart';

void main() {
  late LoginProvider provider;
  late MockLoginApiService mockApi;

  setUp(() {
    mockApi = MockLoginApiService();
    provider = LoginProvider(mockApi);
  });

  test('initial state is correct', () {
    expect(provider.email, '');
    expect(provider.password, '');
    expect(provider.canSubmit, false);
    expect(provider.isLoading, false);
  });

  test('email and password update correctly', () {
    provider.setEmail('test@example.com');
    provider.setPassword('password123');

    expect(provider.email, 'test@example.com');
    expect(provider.password, 'password123');
    expect(provider.canSubmit, true);
  });

  test('shows email error when submitted with invalid email', () {
    provider.setEmail('invalid');
    provider.setPassword('password');
    provider.submit();

    expect(provider.showEmailError, true);
    expect(provider.showPasswordError, false);
  });

  test('successful login returns true', () async {
    when(
      () => mockApi.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer(
      (_) async => {
        'statusCode': 200,
        'body': {'token': 'abc123'},
      },
    );

    provider.setEmail('test@example.com');
    provider.setPassword('password123');

    final result = await provider.login();

    expect(result, true);
    expect(provider.errorMessage, null);
  });

  test('failed login returns false and sets errorMessage', () async {
    when(
      () => mockApi.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer(
      (_) async => {
        'statusCode': 400,
        'body': {'error': 'user not found'},
      },
    );

    provider.setEmail('test@example.com');
    provider.setPassword('wrong');

    final result = await provider.login();

    expect(result, false);
    expect(provider.errorMessage, 'user not found');
  });
}
