import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_style.dart';
import 'square_tile.dart';

class ContinueWithGoogleAndIosSection extends StatelessWidget {
  const ContinueWithGoogleAndIosSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SquareTile(child: SvgPicture.asset('assets/images/google_icon.svg',height: 50,width: 50,)),
            SizedBox(width: 24,),
            SquareTile(child: SvgPicture.asset('assets/images/ios_icon.svg',height: 50,width: 50,)),
          ],
        ),
        SizedBox(height: 26,),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Not a member? ',style: AppStyles.robotoRegular14(context).copyWith(color: Color(0xff6A6A6A)),),
            Text('Register Now ',style: AppStyles.robotoRegular14(context).copyWith(color: Colors.blueAccent),)


          ],
        ),
      ],
    );
  }
}
