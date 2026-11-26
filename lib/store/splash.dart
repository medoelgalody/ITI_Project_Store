import 'package:flutter/material.dart';

///====================1- write st and choose styles====================
///====================2- before line write im and choose import // write ma and choose material.----------------
///--------------------3- return scaffold if you need screen ====================
///====================4- copy class name and pass to home in main ====================

class OnBoardingRetail extends StatelessWidget {
  const OnBoardingRetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 50),
          Image.asset('assets/images/splash.png'),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}