import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';
import 'package:flutter_app/core/constants/values_manager.dart';
import 'package:flutter_app/features/profile/provider/profile_provider.dart';
import 'package:flutter_app/widgets/form_fields.dart';
import 'package:provider/provider.dart';

class CreateCredentials extends StatefulWidget {
  const CreateCredentials({super.key});

  @override
  State<CreateCredentials> createState() => _CreateCredentialsState();
}

class _CreateCredentialsState extends State<CreateCredentials> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNamecontroller = TextEditingController();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNamecontroller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // First Name
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'First Name',
                  style: TextStyle(
                    color: Color.fromRGBO(71, 85, 105, 1),
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
                TextSpan(
                  text: '*',
                  style: TextStyle(color: const Color.fromRGBO(244, 67, 54, 1)),
                ),
              ],
            ),
            style: TextStyle(fontSize: FontSize.s16),
          ),

          SizedBox(height: AppPadding.p8),
          FormFields(
            hintText: 'Enter your First Name',
            controller: firstNameController,
            onChanged: (value) {},
          ),

          SizedBox(height: AppPadding.p20),

          // Last Name
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Last Name',
                  style: TextStyle(
                    color: Color.fromRGBO(71, 85, 105, 1),
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
                TextSpan(
                  text: '*',
                  style: TextStyle(color: const Color.fromRGBO(244, 67, 54, 1)),
                ),
              ],
            ),
            style: TextStyle(fontSize: FontSize.s16),
          ),

          SizedBox(height: AppPadding.p8),
          FormFields(
            hintText: 'Enter your Last Name',
            controller: lastNamecontroller,
            onChanged: (value) {},
          ),

          SizedBox(height: AppPadding.p40),

          // Next
          SizedBox(
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(0, 119, 229, 1),
                    Color.fromRGBO(30, 64, 175, 1),
                  ],
                ),

                borderRadius: BorderRadius.circular(AppSize.s25),
              ),
              child: ElevatedButton(
                onPressed: () {
                  context.read<ProfileProvider>().nextStep();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  surfaceTintColor: Colors.transparent,
                  disabledBackgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.s25),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    fontSize: FontSize.s14,
                    color: Colors.white,
                    fontWeight: FontWeightManager.medium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
