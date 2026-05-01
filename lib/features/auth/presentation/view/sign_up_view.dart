import 'package:Foodgo_app/core/widgets/custom_background.dart';
import 'package:Foodgo_app/features/auth/presentation/view/widgets/sing_up_view_body.dart';
import 'package:Foodgo_app/features/auth/presentation/view/widgets/sing_up_view_header.dart';
import 'package:flutter/material.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: CustomBackground(child:
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 100,),
            Container(
          padding: EdgeInsets.symmetric(horizontal: 16,vertical: 26),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
            ),
              child: Column(
                children: [
                  SizedBox(height: 50,),
                  SingUpViewHeader(),
                  SizedBox(
                    height: 24,
                  ),
                  SingUpViewBody(),
                ],
              ),

            ),

          ],
        ),
      )),
    );
  }
}

