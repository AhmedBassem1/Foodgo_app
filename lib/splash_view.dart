import 'package:flutter/material.dart';
import 'core/widgets/custom_background.dart';
import 'generated/assets.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomBackground(child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 280,),
            Text(
              "Foodgo",
              style: TextStyle(
                color: Colors.white,
                fontSize: 60,
                fontFamily: 'Lobster',
              ),
            ),
            Spacer(),

            SizedBox(
              height: 280,
              width: double.infinity,
              child: Stack(
                children: [

                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: Image.asset(
                      Assets.imagesSplashImage1,
                      width: 180,
                    ),
                  ),

                  Positioned(
                    left: 120,
                    bottom: 0,
                    child: Image.asset(
                      Assets.imagesSplashImage2,
                      width: 180,
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),),
    );
  }
}

