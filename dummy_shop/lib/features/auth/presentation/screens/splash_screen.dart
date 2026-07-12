import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      Duration(seconds: 3),
          () {
        context.go('/onboarding');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Lottie.asset(
              "assets/animation/splash.json",
              width: 225,
            ),

            SizedBox(height: 10),

            Text(
              "DummyShop",
              style: TextStyle(
                fontSize: 68,
                fontWeight: FontWeight.bold,
                fontFamily: AppTheme.headingFont,
                color: AppTheme.textPrimary,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Work Harder, Shop Smarter!",
              style: TextStyle(
                fontSize: 24,
                fontFamily: AppTheme.headingFont,
                fontStyle: FontStyle.italic,
                color: AppTheme.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}