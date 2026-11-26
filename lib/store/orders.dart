import 'package:flutter_first_project/widgets/orders_item.dart';
import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});
  List<String> dealsPrice = [r'$4,99', r'$5.99', r'$4.00'];
  List<String> orderNumber = [r'#499', r'#599', r'#400'];
  List<String> orderStatus = ['Delivered', 'Cancelled', 'Delivered'];
  List<String> orderDate = ['26/6/2014', '26/6/2014', '26/6/2014'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Orders',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: Color(0xffFF5E00),
            ),
          ),
          centerTitle: true,
          leading: SizedBox(),
          bottom: const TabBar(
            indicatorColor: Color(0xffF37A20),
            labelStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Color(0xffFF5E00),
            ),
            unselectedLabelStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: Color(0xff6D3805),
            ),
            tabs: <Widget>[
              Tab(text: 'Onboarding'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            Center(child: Text("No Items")),
            ListView.separated(
              itemCount: orderStatus.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                return OrdersItem(
                  price: dealsPrice[index],
                  orderNumber: orderNumber[index],
                  orderStatus: orderStatus[index],
                  orderDate: orderDate[index],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}