
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  Widget build(BuildContext context) {
    final Box userbox = Hive.box('userbox');
    final username = userbox.get('username',defaultValue: 'No username');
    final password = userbox.get('password',defaultValue: 'No password');
    final city = userbox.get('city',defaultValue: 'No City');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: Card(
        elevation: 10,
        margin: EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize:MainAxisSize.min ,
            children: [
              Text("username = $username" ,style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),
              SizedBox(height: 20,),
              Text("password = $password"),
              SizedBox(height: 20,),
              Text("city = $city"),
            ],
          ),
        ),
      )
    );
  }
}