import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_flutter_auth/homescreen.dart';
import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

class Rigisterscreen extends StatefulWidget {
  const Rigisterscreen({super.key});

  @override
  State<Rigisterscreen> createState() => _RigisterscreenState();
}

class _RigisterscreenState extends State<Rigisterscreen> {
  TextEditingController usernamecontoller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();


  Future<void> registeruser() async{
    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: usernamecontoller.text, password: passwordcontroller.text);
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen()));

    }catch(e){
      print("error is ${e}");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("errorr ${e}")));

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text("Rigister screen"),
              SizedBox(height: 20,),
              TextFormField(
                controller: usernamecontoller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "username"
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: passwordcontroller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Password"
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){
                registeruser();
          
              }, child: Text("Rigister"))
          
          
            ],
          ),
        ),
      ),
    );
  }
}

