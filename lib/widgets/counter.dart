import 'package:flutter/material.dart';

///==========steps to rebuild==============================
///=========1- convert stless to stateful=================
///=======2- make initial value---------------------------------
///=========3- use setState and make action================

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  ///===========initial value========================
  int counter = 0;

  ///========================================
  @override
  Widget build(BuildContext context) {


    return Container(
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              ///===============setstate=========
              setState(() {
                counter++;
              });
            },
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle),

              child: Icon(Icons.add),
            ),
          ),

          ///=========================================
          Text('$counter'),

          ///=======================================
          GestureDetector(
            onTap: () {
              setState(() {
                if (counter > 0) {
                  counter--;
                }
              });
            },
            child: Container(
              decoration: BoxDecoration(shape: BoxShape.circle),
              child: Icon(Icons.remove),
            ),
          ),
        ],
      ),
    );
  }
}