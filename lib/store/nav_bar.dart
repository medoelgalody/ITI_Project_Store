import 'package:flutter_first_project/store/cart.dart';
import 'package:flutter_first_project/store/categories.dart';
import 'package:flutter_first_project/store/home.dart';
import 'package:flutter/material.dart';

import 'package:flutter_first_project/store/orders.dart';
import 'package:flutter_first_project/store/profile.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});
  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  ///=====initial value=====================
  int currIndex = 0;

  ///=======================================================
  List<Widget> screens = [HomeScreen(), CategoriesScreen(), CartScreen(),
    OrdersScreen(),ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///============================================================
      body: screens[currIndex],
      ///========================================================
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),  BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Orders ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],

        ///=============================================================
        currentIndex: currIndex,
        onTap: (value) {
          setState(() {
            currIndex = value;
          });
        },

        ///======================================================
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xffFF5E00),
      ),
    );
  }
}