import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/home/widgets/profile_avatar.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:flutter_app/routes/route_manager.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: const Color.fromRGBO(248, 250, 252, 1),
          body: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Profile Picture
                ProfileAvatar(
                  imageFile: provider.profileImage,
                  username: provider.username,
                ),
                const SizedBox(height: 16),

                // Username
                Text(
                  "Juan Dela Cruz",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(15, 23, 42, 1),
                  ),
                ),

                // Email
                const Text(
                  'juan@email.com',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color.fromRGBO(100, 116, 139, 1),
                  ),
                ),

                const SizedBox(height: 32),

                const Divider(),

                const SizedBox(height: 24),

                // Logout button
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p50),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _onLogout(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromRGBO(239, 68, 68, 1),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onLogout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, Routes.loginRoute, (_) => false);
  }
}
