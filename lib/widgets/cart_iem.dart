import 'package:flutter/material.dart';

import 'counter.dart';

class CartIem extends StatelessWidget {
  const CartIem({
    super.key,
    required this.fName,
    required this.fPrice,
    required this.fImage,
  });
  final String fName;
  final String fPrice;
  final String fImage;
  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        color: Colors.red,
        child: Icon(Icons.delete,color: Colors.white,),
      ),

      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 8),
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(child: Image.asset(fImage)),

                ///===================================
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fName),

                      Row(children: [

                        Counter(),

                        Text(fPrice)]),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}