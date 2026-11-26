import 'package:flutter/material.dart';

///====================1- write st and choose styles====================
///====================2- before line write im and choose import // write ma and choose material.----------------
///--------------------3- return scaffold if you need screen ====================
///--------------------4- copy class name and pass to home in main ==========

import 'package:flutter_first_project/widgets/profile_item.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isOn = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: SizedBox(),
        backgroundColor: Colors.white,
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: Color(0xffFF5E00),
          ),
        ),
        centerTitle: true,

      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileItem(title: 'EditProfile', icon: Icons.person),
          ProfileItem(title: 'Change Password', icon: Icons.key),
          ProfileItem(title: 'My Cards', icon: Icons.wallet),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0,vertical: 10),
            child: Text(
              'App Settings ',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xffFF5E00),
              ),
            ),
          ),

          ///============
          SwitchListTile(
            activeTrackColor: Color(0xffFF5E00),
            value: isOn,
            onChanged: (value) {
              setState(() {
                isOn = value;
              });
            },
            title: Text(
              'Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xff804F1E),
              ),
            ),
            secondary: Icon(
              Icons.notifications_none,
              color: Color(0xff804F1E),
              size: 30,
            ),
          ),

          ///========================================================
          ProfileItem(
            title: 'Language',
            icon: Icons.language,
            trailingWidget: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('English'),
                Icon(Icons.arrow_forward_ios_rounded, color: Color(0xff804F1E)),
              ],
            ),
          ),
          ProfileItem(
            title: 'LogOut',
            icon: Icons.logout,
            trailingWidget: SizedBox(),
          ),
        ],
      ),
    );
  }
}