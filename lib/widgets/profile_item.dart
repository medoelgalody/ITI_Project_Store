import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.title,
    required this.icon,
    this.trailingWidget,
  });
  final String title;
  final IconData icon;
  final Widget? trailingWidget;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Color(0xff804F1E), size: 30),

      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xff804F1E),
        ),
      ),


      trailing:
      trailingWidget ??
          Icon(Icons.arrow_forward_ios_rounded, color: Color(0xff804F1E)),
    );
  }
}