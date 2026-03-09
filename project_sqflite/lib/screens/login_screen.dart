import 'package:flutter/material.dart';
import 'package:project_sqflite/models/user_model.dart';
import 'package:project_sqflite/screens/home_screen.dart';
import 'package:project_sqflite/service/user_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  void _saveUser() async{
    final email = emailcontroller.text;
    final password = passwordcontroller.text;
    final name = usernamecontroller.text;

    if(email.isNotEmpty && password.isNotEmpty&& name.isNotEmpty){
      final user = UserModel(
        name: name, 
        email: email,
         password: password);
         await UserService().insertUSer(user);
         Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all the detailes")));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: usernamecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "name"
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "email"
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller:passwordcontroller ,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "password"
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
        
            }, child: Text("submit"))
          ],
        ),
      ),
    );
  }
}