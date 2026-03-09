import 'package:flutter/material.dart';
import 'package:supabase_auth_prac/auth/login_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RigistrationScreen extends StatefulWidget {
  const RigistrationScreen({super.key});

  @override
  State<RigistrationScreen> createState() => _RigistrationScreenState();
}

class _RigistrationScreenState extends State<RigistrationScreen> {

  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  void signUp() async{
    try{
      final res = await Supabase.instance.client.auth.signUp(
      email: emailcontroller.text,
      password:passwordcontroller.text);

      if(res.user != null){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("rigistration failed")));
      }
    }catch(e){
      print("error $e");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("failed due to $e")));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Rigistration screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
           Text("Rigistration Form",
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
            signUp();
        
           }, child: Text("Rigister"))
          ],
        ),
      ),
    );
  }
}