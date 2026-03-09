// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
// import 'package:hive_data_proj/home_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   TextEditingController usernameController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController cityController = TextEditingController();

//   final Box userbox = Hive.box('userbox');

//   void savetask() async{
//     final username=usernameController.text;
//     final password=passwordController.text;
//     final city=cityController.text;

//   if(username.isNotEmpty && password.isNotEmpty && city.isNotEmpty){
//      userbox.put("username",username);
//       userbox.put("password",password);
//       userbox.put("city",city);
//       Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));

//   }else{
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("please fill all fields")));
//   }}

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Login Screen'),
//       ),
//       body:Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             TextFormField(
//               controller: usernameController,
//               decoration: InputDecoration(border:OutlineInputBorder(),
//               labelText: 'Username',
//               hintText: 'Enter your username'
//               ),
//             ),
//             SizedBox(height:20),
//             TextFormField(
//               controller: passwordController,
//               decoration: InputDecoration(border: OutlineInputBorder(),
//               labelText: 'password'),
//             ),
//             SizedBox(height: 20,),
//              TextFormField(
//               controller: cityController,
//               decoration: InputDecoration(border: OutlineInputBorder(),
//               labelText: 'City'),
//             ),
//             SizedBox(height: 20,),
//             ElevatedButton(
//               onPressed: () {
//                 savetask();
//                 Navigator.push(
//   context,
//   MaterialPageRoute(builder: (context) => HomeScreen()),
// );

                
//               },
//               child: const Text('Login'),
//             ),
            
//           ],
//         ),
//       )
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_data_proj/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cityController = TextEditingController();

  final Box userbox = Hive.box("userbox");
  void savetask() async{
    final username= usernameController.text;
    final password = passwordController.text;
    final city = cityController.text;

    if(username.isNotEmpty && password.isNotEmpty && city.isNotEmpty){
      userbox.put("username", username);
      userbox.put("password", password);
      userbox.put("city", city);
      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));

    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("invalid details ")));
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
              controller: usernameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "username",
                hintText: "please enter ur username "
        
              ),
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: passwordController,
              decoration:InputDecoration(
                border: OutlineInputBorder(),
                labelText: "password",
                hintText: "please enter ur valid password"
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: cityController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "city",
                hintText: "please enter ur city"
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              savetask();
        
            }, child: Text("login"))
          ],
        ),
      ),
    );
  }
}