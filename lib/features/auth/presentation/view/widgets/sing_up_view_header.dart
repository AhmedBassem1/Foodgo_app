import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/app_style.dart';

class SingUpViewHeader extends StatelessWidget {
  const SingUpViewHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset('assets/images/Foodgo.svg',colorFilter: ColorFilter.mode(Color(0xff3C2F2F), BlendMode.srcIn,) ,),
        Text('Order your favourite food!',style: AppStyles.poppinsMedium16(context).copyWith(
            fontSize: 18,color: Color(0xff6A6A6A)),),
        SizedBox(height: 24,),
      ],
    );
  }
}
