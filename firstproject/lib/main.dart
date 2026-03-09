import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Home(),
));

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My First App"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 193, 8, 8),
      ),
      body:Row(
        children: [
          Expanded(
            flex:3,
            child: Container(
              padding: EdgeInsets.all(30.0),
              color:Colors.cyan,
              child:Text("one")
            ),
          ),
          Expanded(
            flex:2,
            child: Container(
             padding: EdgeInsets.all(30.0),
              color:Colors.amber,
              child:Text("two")
            ),
          ),
          Expanded(
            flex:1,
            child: Container(
               padding: EdgeInsets.all(30.0),
              color:Colors.pinkAccent,
              child:Text("three")
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Text("click me here"),
        onPressed: () {
          print("Button clicked!");
        },
        backgroundColor: Colors.red.shade600,
      ),
    );
  }
}
