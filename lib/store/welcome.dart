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
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 50),
          Image.asset('assets/images/welcome.png'),
          SizedBox(height: 20),
          Text('Welcome to our app',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,fontWeight: FontWeight.w400,color: Color(0xff7F4E1D)
            ) ,
          ),
          Text('Shop online and get groceries \n delivered from stores to your home in as fast as 1 hour .',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 16,fontWeight: FontWeight.w400,color: Color(0xff7F4E1D)
            ) ,
          ),
        ],
      ),
    );
  }
}