import 'package:flutter/material.dart';

class CredentialRules extends StatelessWidget {
  final String text;
  final bool isValid;

  const CredentialRules({super.key, required this.text, required this.isValid});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.check,
          size: 18,
          color: isValid
              ? const Color.fromRGBO(59, 130, 246, 1)
              : const Color.fromRGBO(203, 213, 225, 1),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: const Color.fromRGBO(100, 116, 139, 1),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
