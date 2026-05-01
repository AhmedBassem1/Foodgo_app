import 'package:flutter/material.dart';

class CustomBackground extends StatelessWidget {
  const CustomBackground({
    super.key, required this.child,
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xffFF939B),
            Color(0xffEF2A39),

          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: [0.01, 0.9],
        ),
      ),
      child: child,
    );
  }
}
