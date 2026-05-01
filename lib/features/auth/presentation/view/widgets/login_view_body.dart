import 'package:flutter/material.dart';
import '../../../../../core/utils/app_style.dart';
import 'continue_with_google_and_ios_section.dart';
import 'login_view_body_text_form_field.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LoginViewBodyTextFormField(),
        Row(
          children: [
            Expanded(
              child: Divider(
                height: 26 * 2,
                color: Color(0xffE8E8E8),
                thickness: 1,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text("Or continue with",style: AppStyles.interMedium14(context).copyWith(color: Color(0xff808080)),),
            ),
            Expanded(
              child: Divider(
                height: 26 * 2,
                color: Color(0xffE8E8E8),

                thickness: 1,
              ),
            ),
          ],
        ),
        SizedBox(height: 18,),
        ContinueWithGoogleAndIosSection(),
      ],
    );
  }
}


