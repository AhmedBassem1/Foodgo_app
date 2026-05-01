import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_style.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_form_field.dart';

class LoginViewBodyTextFormField extends StatelessWidget {
  const LoginViewBodyTextFormField({
    super.key,
  });
  @override
  Widget build(BuildContext context) {

    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey();

    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextFormField(hintText: 'Email Address', isPassword: false,suffixIcon: Icon(Icons.email_rounded ,color: Colors.blueGrey,),),
          SizedBox(height: 12,),
          CustomTextFormField(hintText: 'Password', isPassword: true, suffixIcon: Icon(Icons.remove_red_eye_rounded ,color: Colors.blueGrey,),),
          SizedBox(height:4 ,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('Forgot Password?', style: AppStyles.interMedium14(context).copyWith(color: Color(0xff3C2F2F),fontSize: 14),)
            ],
          ),
          SizedBox(height: 16,),
          CustomAuthButton(onTap: () {
            if(formKey.currentState!.validate()){
              if (kDebugMode) {
                print('GG');
              }
            }

          }, title: 'LOGIN',),
        ],
      ),
    );
  }
}
