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
        title: Text(
          "Welcome to Home Screen"
        ),
      ),
      body:Card(
        elevation: 20,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("the Entered credentials are "),
              SizedBox(height: 20,),
              Text("username = $username",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),
              SizedBox(height: 20,),
              Text("password = $password",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),
              SizedBox(height: 20,),
              Text("City = $city",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),
              SizedBox(height: 20,),
        
            ],
          ),
        ),
      ),
    );
  }
}