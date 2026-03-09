import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_signingoogle_prac/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  void signinwithgoogle() async{
    try{
      await Supabase.instance.client.auth.signInWithOAuth(
      OAuthProvider.google,
        redirectTo: "io.supabase.flutter://login-callback/",
    );
      
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    }
    
  }

 

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
     Supabase.instance.client.auth.onAuthStateChange.listen((data){

      final AuthChangeEvent event= data.event;
      final Session? session = data.session;

      if(event == AuthChangeEvent.signedIn && session != null){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
      }

    });
  }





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
              signinwithgoogle();
            }, child: Text("Sign in with google"))
          ],
        ),
      ),
    );
  }
}