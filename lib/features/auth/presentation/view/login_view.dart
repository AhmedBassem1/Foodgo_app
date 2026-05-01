import 'package:Foodgo_app/core/widgets/custom_background.dart';
import 'package:flutter/material.dart';
import 'widgets/login_view_body.dart';
import 'widgets/login_view_header.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomBackground(child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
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
                        LoginViewHeader(),
                        SizedBox(height: 24,),
                        LoginViewBody(),
                      ],
                    ),
                  ),
                ],
                ),
            )
        )
        ),
      ),
    );
  }
}





