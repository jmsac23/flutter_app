import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:flutter_app/features/profile/widgets/create_credentials.dart';
import 'package:flutter_app/features/profile/widgets/create_username.dart';
import 'package:flutter_app/features/profile/widgets/profile_indicator.dart';
import 'package:flutter_app/features/profile/widgets/profile_picture/profile_picture.dart';
import 'package:provider/provider.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProfileProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color.fromRGBO(148, 163, 184, 1),
          ),
          onPressed: () {
            if (provider.currentStep > 0) {
              provider.previousStep();
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Create your Profile',
          style: TextStyle(
            fontWeight: FontWeightManager.bold,
            fontSize: FontSize.s18,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color.fromRGBO(66, 66, 87, 1),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: ProfileIndicator(),
            ),

            const SizedBox(height: 32),

            //  PageView changes content
            Expanded(
              child: PageView(
                controller: provider.pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  CreateCredentials(),
                  CreateUsername(),
                  ProfilePicture(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
