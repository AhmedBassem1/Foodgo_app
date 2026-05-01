import 'package:Foodgo_app/features/auth/presentation/view/profile_view.dart';
import 'package:Foodgo_app/features/cart/presentation/view/cart_view.dart';
import 'package:Foodgo_app/features/home/presentation/view/home_view.dart';
import 'package:Foodgo_app/features/orderHistory/presentation/view/order_history_view.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController controller;
  int currentScreen = 0;
  late List<Widget> screens;

  @override
  void initState() {
    super.initState();
    screens = [HomeView(), CartView(), OrderHistoryView(), ProfileView()];

    controller = PageController(initialPage: currentScreen);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        extendBody: true,
        body: PageView(
          controller: controller,
          onPageChanged: (index) {
            setState(() {
              currentScreen = index;
            });
          },
          children: screens,
        ),
        bottomNavigationBar: CurvedNavigationBar(
          color: Color(0xffEF2A39),
          backgroundColor: Colors.transparent,
          height: 75,
          onTap: (index) {
            setState(() {
              currentScreen = index;
            });
            controller.jumpToPage(currentScreen);
          },
          index: currentScreen,
          items: [
            SvgPicture.asset('assets/images/home.svg', height: 24, width: 24),
            SvgPicture.asset('assets/images/user.svg', height: 24, width: 24),
            SvgPicture.asset('assets/images/chat.svg', height: 24, width: 24),
            SvgPicture.asset(
              'assets/images/cart-shopping-regular-full.svg',
              height: 24,
              width: 24,
            ),
          ],
        ),
      ),
    );
  }
}
