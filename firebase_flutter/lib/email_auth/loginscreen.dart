import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController usernamecontoller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("login screen"),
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

            }, child: Text("Login"))


          ],
        ),
      ),
    );
  }
}