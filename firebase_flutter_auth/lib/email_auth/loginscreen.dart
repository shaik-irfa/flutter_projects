import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter_auth/email_auth/rigisterscreen.dart';
import 'package:firebase_flutter_auth/homescreen.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController usernamecontoller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  Future<void> loginuser() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: usernamecontoller.text.trim(),
        password: passwordcontroller.text.trim(),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const Homescreen(),
        ),
      );
    } catch (e) {
      print("error is $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("errorr $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("login screen"),
              const SizedBox(height: 20),
              TextFormField(
                controller: usernamecontoller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "username",
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: passwordcontroller,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Password",
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  loginuser();
                },
                child: const Text("Login"),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Rigisterscreen(),
                    ),
                  );
                },
                child: const Text("Dont have an account rigister here"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
