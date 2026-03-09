import 'package:flutter/material.dart';
import 'package:flutterpractice/loginscreen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});



  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  void initState(){
    super.initState();
    Future.delayed(const Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const LoginScreen()),
      );

    });
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network("https://th.bing.com/th/id/R.2a55f56a510bcb9aa9b8d32aca92e388?rik=26%2buZFDl0HaG6w&riu=http%3a%2f%2fpngimg.com%2fuploads%2fmercedes_logos%2fmercedes_logos_PNG31.png&ehk=JXnubC%2boJEUmjjaTMg2JGt%2boHJlV1mIK7RLBKAWS8EY%3d&risl=&pid=ImgRaw&r=0"),
            SizedBox(height: 10,),
            Text("Welcome to splash screen",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold
            ),)
          ],
        ),
      ),
    );
  }
}