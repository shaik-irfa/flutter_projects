import 'package:flutter/material.dart';
import '../widgets/animated_box.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  void _incrementCounter() {
    setState(() {
      counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      counter--;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter & Rebuilds")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text("Counter: $counter", style: const TextStyle(fontSize: 28)),

          const SizedBox(height: 20),
          const AnimatedBox(), // Will show animation related info in Performance tab



          const SizedBox(height: 20),
          Image.asset(
            'assets/defender_car.jpg',
            width: 150,
          ), // Used for checking "oversized image"

          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _incrementCounter,
                child: const Text("+"),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: _decrementCounter,
                child: const Text("-"),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text("Hello", style: TextStyle(fontSize: 30)),
              SizedBox(width: 10),
              Icon(Icons.star, size: 30),
            ],
          ),
        ],
      ),
    );
  }
}
