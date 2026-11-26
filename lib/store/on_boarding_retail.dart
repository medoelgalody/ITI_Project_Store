import 'package:flutter_first_project/store/sign_in.dart';
import 'package:flutter_first_project/store/sign_up.dart';
import 'package:flutter/material.dart';

///====================1- write st and choose stless=================================
///===================2- before line write im and choose import // write ma and choose material-------------------
///--------------------3- return scaffold if you need screen =-=============================
///===================4- copy class name and pass to home in main ===========================================
class OnBoardingRetail extends StatelessWidget {
  const OnBoardingRetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 50),
            Image.asset('assets/images/welcome.png',height: 360,),
            SizedBox(height: 20),

            Text(
              'Welcome to our app',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Color(0xff7F4E1D),
              ),
            ),
            SizedBox(height: 20),

            Text(
              'Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour .',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xff7F4E1D),
              ),
            ),
            SizedBox(height: 50),

            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => SignUpScreen(),));
              },
              style:ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFF5E00),
                  fixedSize: Size.fromHeight(50)
              ) ,
              child: Text(
                'Sign up',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 40),

            ElevatedButton(
              style:ElevatedButton.styleFrom(
                  fixedSize: Size.fromHeight(50),
                  backgroundColor: Colors.white,
                  side: BorderSide(color: Color(0xffFF5E00))
              ) ,
              onPressed: () {

                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => SignInScreen(),)


                );


              },
              child: Text(
                'Sign in',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 17,
                  color: Color(0xffFF5E00),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}