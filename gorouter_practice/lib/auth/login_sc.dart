import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});
  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  Future<void> _saveDetails() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', emailController.text);
    await prefs.setString('password', passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Screen'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Form(key:_formKey,
      child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Login',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold)),
          SizedBox(height: 20,),
          TextFormField(
            controller: emailController,
            decoration:InputDecoration(
              hintText: 'Email',
              labelText: 'please enter your email',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              )
            ) ,
            validator: (value){
              if(value==null || value.isEmpty){
                return 'Please enter your email';
              }else {
                return null;}
              },
          ),
          SizedBox(height: 20,),
          TextFormField(
            controller: passwordController,
            decoration: InputDecoration(
              hintText: 'Password',
              labelText: 'please enter valid password',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              )
            ),
            validator: (value){
              if(value==null || value.isEmpty){
                return 'Please enter your password';
              }else{
                return null;
              }
            },
          ),
          SizedBox(height: 20,),
          ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _saveDetails();
                    context.go("/home");
                  }
                },
                child: Text("Submit"),
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?"),
                  TextButton(
                    onPressed: () {
                      context.go("/register");
                    },
                    child: Text("Register"),
                  ),
                ],
              ),
          

        ],
      )

      ),
    ),
    );
  }
}