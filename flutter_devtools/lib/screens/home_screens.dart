import 'package:flutter/material.dart';
import 'counter_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DevTools Home')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Open Counter Screen'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CounterScreen()),
            );
          },
        ),
      ),
    );
  }
}
