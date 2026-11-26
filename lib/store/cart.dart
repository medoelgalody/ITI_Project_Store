

import 'package:flutter_first_project/widgets/cart_iem.dart';
import 'package:flutter/material.dart';
class CartScreen extends StatelessWidget {
  CartScreen({super.key});
  List<String>dealsName=['Apple' ,'Banana ' , 'Apple' ,'Banana ' ];
  List<String>dealsPrice=[r'$4,99' ,r'$5.99' , r'$4,99' ,r'$5.99'];
  List<String>dealsImage=['assets/images/apple.png' ,
    'assets/images/banana.png' , 'assets/images/apple.png','assets/images/banana.png'];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Categories'),
        leading: SizedBox(),
      ),
      body:Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: dealsName.length,
              itemBuilder: (context, index) {
                return CartIem(
                    fImage: dealsImage[index],
                    fName: dealsName[index],
                    fPrice: dealsPrice[index]
                );
              },),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF5E00),
                fixedSize: Size.fromHeight(50),
              ),
              child: Text(
                'CheckOut',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}