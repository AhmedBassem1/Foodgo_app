import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_form_field.dart';

class SingUpViewBody extends StatelessWidget {
  const SingUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          hintText: 'Name',
          isPassword: false,
          suffixIcon: Icon(Icons.person_2_rounded, color: Colors.blueGrey),
        ),
        SizedBox(height: 12),
        CustomTextFormField(
          hintText: 'Email Address',
          isPassword: false,
          suffixIcon: Icon(Icons.email_rounded, color: Colors.blueGrey),
        ),
        SizedBox(height: 12),
        CustomTextFormField(
          hintText: 'Password',
          isPassword: true,
          suffixIcon: Icon(
            Icons.remove_red_eye_rounded,
            color: Colors.blueGrey,
          ),
        ),
        SizedBox(height: 12),
        CustomTextFormField(
          hintText: 'Confirm',
          isPassword: true,
          suffixIcon: Icon(
            Icons.remove_red_eye_rounded,
            color: Colors.blueGrey,
          ),
        ),
        SizedBox(height: 22),
        CustomAuthButton(onTap: () {}, title: 'SING UP'),
        SizedBox(height: 26),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You are a member? ',
              style: AppStyles.robotoRegular14(
                context,
              ).copyWith(color: Color(0xff6A6A6A)),
            ),
            Text(
              'Login Now ',
              style: AppStyles.robotoRegular14(
                context,
              ).copyWith(color: Colors.blueAccent),
            ),
          ],
        ),
      ],
    );
  }
}
