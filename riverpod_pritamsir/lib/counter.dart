import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_pritamsir/counterProvider.dart';
import 'package:riverpod_pritamsir/homescreen.dart';

class Counter extends ConsumerWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data=ref.watch(counter).toString();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Screen'),
        leading: BackButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen()));
        },
      )),
      body: Center(
        child: Text(data)
        ),
      
    );
  }
}