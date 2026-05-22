import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shopdika/auth/login.dart';
import 'package:shopdika/homepage.dart';
import 'package:shopdika/onboarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const OnBoarding(),
        ),
      );
    });
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset('./lib/images/shoppingcart.png',height: 300,width: 250,),
      ),
    );
  }
}