import 'package:authentication_form/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatelessWidget {


  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


  void saveUser() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("Username",usernameController.text);
    await prefs.setString("Password",passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Screen'),
      ),
          body:Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: usernameController,
              decoration: InputDecoration(border:OutlineInputBorder(),
              labelText: 'Username',
              hintText: 'Enter your username'
              ),
            ),
            SizedBox(height:20),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(border:OutlineInputBorder(),
              labelText:'Password',
              hintText:'Enter your password'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                saveUser();
                Navigator.push(context,MaterialPageRoute(builder: (context)=>Homescreen()));
              },
              child: const Text('Login'),
            ),
          ],

        ),
      )
      

      );
  }
}

