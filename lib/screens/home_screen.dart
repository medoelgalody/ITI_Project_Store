import 'package:flutter/material.dart';
import '../../counter_db.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  @override
  void initState() {
    super.initState();

    loadCounter();
  }

  // Load saved counter
  Future<void> loadCounter() async {
    counter = await CounterDb.getCounter();

    setState(() {});
  }

  // Increase
  Future<void> increaseCounter() async {
    counter++;

    await CounterDb.setCounter(counter);

    setState(() {});
  }

  // Decrease
  Future<void> decreaseCounter() async {
    if (counter > 0) {
      counter--;

      await CounterDb.setCounter(counter);

      setState(() {});
    }
  }

  // Reset
  Future<void> resetCounter() async {
    counter = 0;

    await CounterDb.setCounter(counter);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'You have pushed the button this many times:',
              style: TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              '$counter',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.teal,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Plus
            InkWell(
              onTap: increaseCounter,
              child: const Text(
                '+ Press Me',
                style: TextStyle(
                  color: Colors.teal,
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Minus
            InkWell(
              onTap: decreaseCounter,
              child: const Text(
                '− Press Me',
                style: TextStyle(
                  color: Colors.teal,
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),

      // Reset Button
      floatingActionButton: FloatingActionButton(
        onPressed: resetCounter,
        backgroundColor: Colors.teal,
        child: const Icon(
          Icons.refresh,
          color: Colors.white,
        ),
      ),
    );
  }
}