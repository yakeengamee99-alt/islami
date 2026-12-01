import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/routes/app_routes.dart';
import 'package:islami/core/theme/app_colors.dart';

class SplashScreens extends StatefulWidget {
  SplashScreens({super.key});

  @override
  State<SplashScreens> createState() => _SplashScreensState();
}

class _SplashScreensState extends State<SplashScreens> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, AppRoutes.onBoarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Image.asset("assets/images/background.png", fit: BoxFit.cover),
          Center(
            child: ZoomIn(
              duration: Duration(microseconds: 800),
              child: Image.asset(
                "assets/images/islami_logo.png",
                width: size.width * 0.4,
              ),
            ),
          ),
          Positioned(
            top: size.height * 0.05,
            right: 0,
            left: 0,
            child: ZoomIn(
              duration: Duration(microseconds: 800),
              child: Image.asset("assets/images/Mosque-01 1.png"),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            bottom: size.width * 0.05,
            child: Row(
              mainAxisAlignment: .center,
              children: [
                SlideInUp(
                  duration: Duration(microseconds: 800),
                  child: Image.asset(
                    "assets/images/route1.png",
                    width: size.width * 0.5,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 0,
            right: size.width * 0.05,
            child: SlideInDown(
              duration: Duration(microseconds: 800),
              child: Image.asset("assets/images/Glow.png"),
            ),
          ),
          Positioned(
            right: 0,
            bottom: size.height * 0.15,
            child: SlideInRight(
              duration: Duration(microseconds: 800),
              child: Image.asset("assets/images/shape.png"),
            ),
          ),

          Positioned(
            left: 0,
            top: size.height * 0.2,
            child: Transform.flip(
              flipX: true,
              child: SlideInLeft(
                duration: Duration(microseconds: 800),
                child: Image.asset("assets/images/shape.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
