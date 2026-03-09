import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_pritamsir/counter.dart';
import 'package:riverpod_pritamsir/counterProvider.dart';

class Homescreen extends ConsumerWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count=ref.watch(counter);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homescreen'),
        leading:IconButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Counter()));
        }, icon: Icon(Icons.add_ic_call_outlined)),
      ),
      body:Column(
        children: [
          Text('Counter value: ${count.toString()}'),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){
            ref.read(counter.notifier).state++;
          }, child: Text('Increment Counter'))
        ],
      ));
  }
}