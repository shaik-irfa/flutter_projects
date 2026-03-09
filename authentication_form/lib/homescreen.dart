import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  var username="";
  var password="";
  void getUser() async{
    final prefs = await SharedPreferences.getInstance();
    setState(() {
       username = prefs.getString("Username")  ?? "nhjnbjk";
      password =  prefs.getString("Password")   ?? "hiii";
      });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUser();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homescreen'),
      ),
      body:  Center(
        child: Column(
          children: [
          Text(username,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
          SizedBox(height: 20,),
          Text(password,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
          ],

        ),

      ),
    );
  }
}