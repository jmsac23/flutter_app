import 'dart:io';

import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final File? imageFile;
  final String username;

  const ProfileAvatar({
    super.key,
    required this.imageFile,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 60,
      backgroundColor: const Color.fromRGBO(226, 232, 240, 1),
      backgroundImage: imageFile != null ? FileImage(imageFile!) : null,
    );
  }
}
