import 'package:flutter/material.dart';

class OrdersItem extends StatelessWidget {
  const OrdersItem({super.key, required this.price, required this.orderNumber, required this.orderStatus, required this.orderDate});
  final String price;
  final String orderNumber;
  final String orderStatus;
  final String orderDate;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      trailing: Text(price),
      leading: CircleAvatar(
        backgroundColor: Color(0xffF37A20),
        child: Icon(Icons.shopping_basket_outlined, color: Colors.white),
      ),
      title: Text('Order $orderNumber'),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(orderStatus),
          Text(orderDate),
        ],
      ),
    );
  }
}