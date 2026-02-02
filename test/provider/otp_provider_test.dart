import 'package:flutter_app/features/auth/otp/provider/otp_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('initial state is correct', () {
    final provider = OtpProvider(ticker: (_, __) {});

    expect(provider.remainingSeconds, 300);
    expect(provider.isExpired, false);
    expect(provider.otp, '');
    expect(provider.isOtpComplete, false);
  });

  test('OTP becomes complete when all digits are filled', () {
    final provider = OtpProvider(ticker: (_, __) {});

    for (final controller in provider.controllers) {
      controller.text = '1';
    }

    expect(provider.otp, '111111');
    expect(provider.isOtpComplete, true);
  });

  test('clearOtp clears all fields', () {
    final provider = OtpProvider(ticker: (_, __) {});

    for (final controller in provider.controllers) {
      controller.text = '9';
    }

    provider.clearOtp();

    expect(provider.otp, '');
    expect(provider.isOtpComplete, false);
  });

  test('timer expires at 0 instantly (no real time)', () {
    late void Function() tick;

    final provider = OtpProvider(
      ticker: (_, onTick) {
        tick = onTick;
      },
    );

    provider.startTimer();

    for (int i = 0; i < 300; i++) {
      tick();
    }

    expect(provider.remainingSeconds, 0);
    expect(provider.isExpired, true);
  });
}
