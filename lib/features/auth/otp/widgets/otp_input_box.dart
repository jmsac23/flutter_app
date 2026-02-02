import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/auth/otp/provider/otp_provider.dart';
import 'package:provider/provider.dart';

class OtpInputRow extends StatelessWidget {
  const OtpInputRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Enter OTP*'),
        SizedBox(height: AppSize.s10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (index) => _OtpBox(index: index)),
        ),
      ],
    );
  }
}

class _OtpBox extends StatelessWidget {
  final int index;

  const _OtpBox({required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OtpProvider>();
    final controller = provider.controllers[index];

    final bool hasValue = controller.text.isNotEmpty;

    return SizedBox(
      width: 50,
      height: 100,
      child: TextFormField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(
          fontSize: FontSize.s18,
          fontWeight: FontWeightManager.medium,
        ),
        decoration: InputDecoration(
          hintText: '0',
          hintStyle: TextStyle(color: Color.fromRGBO(148, 163, 184, 1)),
          counterText: '',
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: hasValue
                  ? const Color.fromRGBO(59, 130, 246, 1)
                  : const Color.fromRGBO(203, 213, 225, 1),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Color.fromRGBO(59, 130, 246, 1),
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
