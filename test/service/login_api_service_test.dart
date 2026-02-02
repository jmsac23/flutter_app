import 'package:flutter_app/core/constants/app_constant.dart';
import 'package:flutter_app/features/auth/login/data/login_api_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late LoginApiService service;

  setUp(() {
    service = LoginApiService(apiKey: AppConstant.reqresApi);
  });

  test('successful login returns token', () async {
    final result = await service.login(
      email: 'eve.holt@reqres.in',
      password: 'cityslicka',
    );

    expect(result['statusCode'], 200);
    expect(result['body']['token'], isNotNull);
  });

  test('invalid login returns error', () async {
    final result = await service.login(
      email: 'wrong@email.com',
      password: 'wrong',
    );

    expect(result['statusCode'], isNot(200));
    expect(result['body']['error'], isNotNull);
  });
}
