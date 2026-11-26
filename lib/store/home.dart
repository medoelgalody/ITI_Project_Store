import 'package:flutter/material.dart';
import 'package:flutter_first_project/widgets/category.dart';

///====================1- write st and choose styles====================
///====================2- before line write im and choose import // write ma and choose material.----------------
///--------------------3- return scaffold if you need screen ====================
///--------------------4- copy class name and pass to home in main ====================

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});


  List<String> categName = [
    'Fruits',
    'Vegtables',
    'Meat',
    'Fruits',
    'Vegtables',
    'Meat',
  ];

  List<String> categImage = [
    'assets/images/enab.png',
    'assets/images/vegatables.png',
    'assets/images/meat.png',
    'assets/images/enab.png',
    'assets/images/vegatables.png',
    'assets/images/meat.png',
  ];


  List<String> productName = [
    'Red Apple',
    'Orginal Banana',
    'Red Apple',
    'Orginal Banana',
  ];

  List<String> productImage = [
    'assets/images/apple.png',
    'assets/images/banana.png',
    'assets/images/apple.png',
    'assets/images/banana.png',
  ];

  List<String> productPrice = [
    '4,99',
    '5,99',
    '4,99',
    '5,99',

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/bord.png',
              height: 180,
            ),

            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Category',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categName.length,
                itemBuilder: (context, index) {
                  return Category(
                    categName: categName[index],
                    categImage: categImage[index],
                  );
                },
              ),
            ),

            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    'Popular Deals',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff754B20),
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.pink,
                        width: 1.5,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 3,
                      vertical: 1,
                    ),
                    child: const Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 155,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: productName.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 122,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(7),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Center(
                              child: Image.asset(
                                productImage[index],
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          Text(
                            productName[index],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff754B20),
                            ),
                          ),

                          const Text(
                            '1kg,price',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                            children: [
                              Text(
                                '\$ ${productPrice[index]}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepOrange,
                                ),
                              ),
                              Container(
                                width: 25,
                                height: 25,
                                decoration: const BoxDecoration(
                                  color: Color(0xff34A853),
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}