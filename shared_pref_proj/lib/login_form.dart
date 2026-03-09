
// import 'package:flutter/material.dart';
// import 'package:shared_pref_proj/homescreen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginForm extends StatefulWidget {
//   const LoginForm({super.key});

//   @override
//   State<LoginForm> createState() => _LoginFormState();
// }

// class _LoginFormState extends State<LoginForm> {

//     TextEditingController usernamecController =TextEditingController();
//     TextEditingController passwordController = TextEditingController();

//     void SaveUser() async{
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString("username",usernamecController.text);
//         await prefs.setString("Password", passwordController.text);
//     }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar:AppBar(
//             title: Text("This is the Login screen",
//             style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold
//             ),),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//              children: [
//               Text("Login Screen",
//               style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//               ),),
//               SizedBox(height: 20,),
//               TextFormField(
//                   controller: usernamecController,
//                   decoration: InputDecoration(
//                       border: OutlineInputBorder(),
//                       labelText: "username"
//                   ),
//               ),
//               SizedBox(height: 20,),
//               TextFormField(
//                   controller: passwordController,
//                   decoration: InputDecoration(
//                       border: OutlineInputBorder(),
//                       labelText: "Password",
//                   ),
//               ),
//               SizedBox(height: 20,),
//               ElevatedButton(onPressed:(){
//                   SaveUser();
//                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen()));
          
//               }, child: Text("login"))
//              ],
//           ),
//         ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_pref_proj/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void saveUser() async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", usernameController.text);
    await prefs.setString("password",passwordController.text);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login form "),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Username",
                  hintText: "enter ur valid username"
                ),
                
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "password",
                  hintText: "enter ur valid password"
                ),
                
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                saveUser();
               Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homescreen()));
              }, child: Text("login"))
              
            ],
          ),
        ),
      ),
    );
  }
}