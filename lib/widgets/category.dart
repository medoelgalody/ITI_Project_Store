
import 'package:flutter/material.dart';

class Category  extends StatelessWidget {
  const Category ({super.key, required this.categName, required this.categImage});

final String  categName;
final String categImage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Color(0xffEDD0FF),
          radius: 45,
          child: Image.asset(categImage),

        ),
        Text(categName,
          style: TextStyle(
            fontSize: 15,fontWeight: FontWeight.w400,
          ) ,
        )
      ],
    );

  }
}
