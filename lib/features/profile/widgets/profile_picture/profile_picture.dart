import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:flutter_app/features/profile/widgets/profile_picture/profile_button.dart';
import 'package:flutter_app/routes/route_manager.dart';
import 'package:provider/provider.dart';

class ProfilePicture extends StatelessWidget {
  const ProfilePicture({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 24),

          // Title
          Text(
            'Profile Picture',
            style: TextStyle(
              fontSize: FontSize.s18,
              fontWeight: FontWeightManager.bold,
              color: const Color.fromRGBO(30, 41, 59, 1),
            ),
          ),

          const SizedBox(height: 32),

          // Avatar Placeholder
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color.fromRGBO(226, 232, 240, 1),
                  border: Border.all(
                    color: const Color.fromRGBO(255, 255, 255, 1),
                    width: 5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                //  Inner image
                child: Center(
                  child: ClipOval(
                    child: SizedBox(
                      width: provider.hasImage ? 180 : 50,
                      height: provider.hasImage ? 180 : 100,
                      child: provider.hasImage
                          ? Image.file(
                              provider.profileImage!,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              'assets/icons/image.png',
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // ===== Action buttons =====
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ProfileButton(
                // icon: Icons.camera_alt_outlined,
                image: Image.asset(
                  'assets/icons/camera.png',
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                ),
                label: 'Take a photo',
                onPressed: () {
                  context.read<ProfileProvider>().takePhoto();
                },
                isUpload: false,
              ),

              SizedBox(width: AppPadding.p10),

              ProfileButton(
                image: Image.asset('assets/icons/upload.png'),
                label: 'Upload a photo',
                onPressed: () {
                  context.read<ProfileProvider>().uploadPhoto();
                },
                isUpload: false,
              ),
            ],
          ),

          SizedBox(height: AppSize.s32),

          //  Next button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: provider.hasImage
                    ? LinearGradient(
                        colors: [
                          Color.fromRGBO(0, 119, 229, 1),
                          Color.fromRGBO(30, 64, 175, 1),
                        ],
                      )
                    : LinearGradient(
                        colors: [
                          Color.fromRGBO(191, 219, 254, 1),
                          Color.fromRGBO(191, 219, 254, 1),
                        ],
                      ),

                borderRadius: BorderRadius.circular(AppSize.s25),
              ),
              child: ElevatedButton(
                onPressed: provider.hasImage
                    ? () {
                        if (provider.isLastStep) {
                          // ✅ Exit onboarding → Home
                          Navigator.pushReplacementNamed(
                            context,
                            Routes.homeRoute,
                          );
                        }
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.s25),
                  ),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    fontSize: FontSize.s14,
                    color: Colors.white,
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
