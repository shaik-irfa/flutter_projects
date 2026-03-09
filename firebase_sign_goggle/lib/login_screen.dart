import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login screen SIG",
         style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold
         ),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "mail"
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: passwordcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "password"
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
        
            }, child: Text("login")),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
            }, child: Text("Sign in with google"))
          ],
        ),
      ),
    );
  }
}