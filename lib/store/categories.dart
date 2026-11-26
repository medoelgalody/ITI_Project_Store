import 'package:flutter/material.dart';


///====================1- write st and choose styles====================
///====================2- before line write im and choose import // write ma and choose material.----------------
///--------------------3- return scaffold if you need screen ====================
///--------------------4- copy class name and pass to home in main ====================


class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final List<String> categName = [
    'Fruits',
    'Vegtables',
    'Meat',
    'Fish',
    'Sea food',
    'Juice',
    'Egg & Milk',
    'Ice cream',
    'Cake',
  ];

  final List<String> categImage = [
    'assets/images/enab.png',
    'assets/images/vegatables.png',
    'assets/images/meat.png',
    'assets/images/enab.png',
    'assets/images/vegatables.png',
    'assets/images/meat.png',
    'assets/images/enab.png',
    'assets/images/vegatables.png',
    'assets/images/meat.png',

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      body: SafeArea(
        child: Container(
          color: Colors.white,
          margin: const EdgeInsets.symmetric(horizontal: 7),

          child: Column(
            children: [

              const SizedBox(height: 18),

              const Text(
                'Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                child: Container(
                  height: 40,

                  decoration: BoxDecoration(
                    color: const Color(0xffF3F3F3),
                    borderRadius: BorderRadius.circular(7),
                  ),

                  child: const TextField(
                    decoration: InputDecoration(
                      border: InputBorder.none,

                      prefixIcon: Icon(
                        Icons.search,
                        size: 20,
                        color: Color(0xff9E9E9E),
                      ),

                      hintText: 'Search',

                      hintStyle: TextStyle(
                        fontSize: 13,
                        color: Color(0xff999999),
                      ),

                      contentPadding: EdgeInsets.only(
                        top: 10,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                  ),

                  itemCount: categName.length,

                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,

                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,

                    childAspectRatio: 0.85,
                  ),

                  itemBuilder: (context, index) {
                    return Column(
                      children: [

                        Container(
                          width: 82,
                          height: 82,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            color: _getCategoryColor(index),
                          ),

                          child: Padding(
                            padding: const EdgeInsets.all(10),

                            child: Image.asset(
                              categImage[index],
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          categName[index],
                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xff754B20),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(int index) {
    List<Color> colors = [
      const Color(0xffE9CFFF), // Fruits
      const Color(0xffffD5B5), // Vegetables
      const Color(0xffffCACA), // Meat
      const Color(0xffffC4C4), // Fish
      const Color(0xffffE29B), // Sea food
      const Color(0xffD7EAC8), // Juice
      const Color(0xffD5F0FF), // Egg & Milk
      const Color(0xffffD5F3), // Ice cream
      const Color(0xffffC994), // Cake
    ];

    return colors[index % colors.length];
  }
}