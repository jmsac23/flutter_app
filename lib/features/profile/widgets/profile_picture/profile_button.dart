import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';

class ProfileButton extends StatelessWidget {
  final IconData? icon;
  final String label;
  final VoidCallback onPressed;
  final Widget? image;
  final bool isUpload;

  const ProfileButton({
    super.key,
    this.icon,
    required this.label,
    required this.onPressed,
    this.image,
    required this.isUpload,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,

      icon: image ?? Icon(icon, color: const Color.fromRGBO(30, 64, 175, 1)),

      label: Text(
        label,
        style: const TextStyle(
          color: Color.fromRGBO(30, 41, 59, 1),
          fontWeight: FontWeightManager.medium,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color.fromRGBO(203, 213, 225, 1)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}
