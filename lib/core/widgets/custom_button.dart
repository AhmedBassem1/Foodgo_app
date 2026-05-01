import 'package:flutter/material.dart';

import '../utils/app_style.dart';

class CustomAuthButton extends StatelessWidget {
  const CustomAuthButton({super.key, required this.onTap, required this.title});
  final String title;
 final  void Function()? onTap ;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xff3C2F2F)
        ),
        child: Center(
          child: Text(title,style: AppStyles.interSemiBold18(context).copyWith(color: Colors.white),),
        ),
      ),
    );
  }
}
