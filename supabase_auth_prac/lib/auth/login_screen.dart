import 'package:flutter/material.dart';
import 'package:supabase_auth_prac/auth/rigistration_screen.dart';
import 'package:supabase_auth_prac/home_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();

  void signIn() async{
    try{
      final res = await Supabase.instance.client.auth.signInWithPassword(
      email: emailcontroller.text,
      password: passwordcontroller.text);

      if(res.user != null){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Failed")));
      }

    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("failed due to $e")));
    }
  }

   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Supabase.instance.client.auth.onAuthStateChange.listen((data){
      final AuthChangeEvent event= data.event;
      final Session? session= data.session;

      if(event==AuthChangeEvent.signedIn && session != null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
      }
    });
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("login screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
           Text("login Form",
           style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.blue
           ),),
           SizedBox(height: 25,),
           TextFormField(
            controller: emailcontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "email"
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
           ElevatedButton(onPressed:(){
              signIn();
           }, child: Text("login")),
           SizedBox(height: 20,),
           TextButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>RigistrationScreen()));
           }, child: Text("Dont have account Rigister here",
           style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue
           ),))
          ],
        ),
      ),
    );
  }
}