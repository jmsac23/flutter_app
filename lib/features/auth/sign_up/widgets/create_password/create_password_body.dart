import 'package:flutter/material.dart';
import 'package:flutter_app/features/auth/sign_up/widgets/create_password/create_password_button.dart'
    show CreatePasswordButton;
import 'package:flutter_app/features/auth/sign_up/widgets/create_password/create_password_fields.dart';
import 'package:flutter_app/widgets/sign_up_bottom.dart';
import 'package:flutter_app/widgets/terms_checkbox.dart';

class CreatePasswordBody extends StatelessWidget {
  const CreatePasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CreatePasswordFields(),
        CreatePasswordButton(),
        TermsCheckbox(),

        SizedBox(
          height: isLandscape
              ? MediaQuery.of(context).size.height * 0.25
              : MediaQuery.of(context).size.height * 0.43,
        ),
        SignUpBottom(),
      ],
    );
  }
}
