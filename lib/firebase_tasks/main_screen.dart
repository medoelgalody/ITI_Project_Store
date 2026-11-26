import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_screen.dart';
import 'home_screenss.dart';

class MainScreenss extends StatelessWidget {
  const MainScreenss({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, userSnapshot) {
        if (userSnapshot.hasData && userSnapshot.data != null) {
          return HomeScreenFire(user:userSnapshot.data!);
        } else {
          return FirebaseUIAuth();
        }
      },
    );
  }
}