
import 'package:flutter/material.dart';
import 'package:sign_in_google_proj/home_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Looogingin extends StatefulWidget {
  const Looogingin({super.key});

  @override
  State<Looogingin> createState() => _LoooginginState();
}

class _LoooginginState extends State<Looogingin> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

    void signIn() async{
      // Supabase.instance.client.auth.signInWithPassword
    try{
      final res=await Supabase.instance.client.auth.signInWithPassword(
      email: _emailController.text,
      password: _passwordController.text);

      if(res.user != null){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> Homescreen()));
      }else{
       ScaffoldMessenger.of(
        context,
       ).showSnackBar(SnackBar(content:Text("Rigistration failed")));
      } 
    }catch(e){
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content:Text(e.toString())));
    }

    

  }

  void signInWithGoogle() async{
    try{
      await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: "io.supabase.flutter://login-callback/",
      );
    }catch(e){
      print("error $e");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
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
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homescreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Login",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2575FC),
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed:(){
                signIn();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2575FC),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Login"),
            ),
            const SizedBox(height: 16),
            // TextButton(
            //   onPressed: () {
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => Regis),
            //     );
            //   },
            //   child: const Text("Don't have an account? Register"),
            // ),
            // SizedBox(height: 20,),
            ElevatedButton(onPressed:(){
              signInWithGoogle();
            }, child: Text("Sign in with google"))
          ],
        ),
      ),
    );
  }
}
