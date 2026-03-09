import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_data_proj_prac/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController UsernameController=TextEditingController();
  TextEditingController PasswordController = TextEditingController();
  TextEditingController cityController=TextEditingController();

  final Box userbox = Hive.box("userbox");
  void saveUSer() async{
    final username = UsernameController.text;
    final password =PasswordController.text;
    final city=cityController.text;

    if(username.isNotEmpty && password.isNotEmpty && city.isNotEmpty){
      userbox.put("username", username);
      userbox.put("Passworrd", password);
      userbox.put("City", city);
      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("pleaes fill all the inputs")));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login screen",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold
        ),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text("LOGIN FORM",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 20,),
            TextFormField(
              controller: UsernameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Username",
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: PasswordController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Password",
              ),
            ),
            SizedBox(height: 20,),
            TextFormField(
              controller: cityController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "city",
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              saveUSer();
            }, child: Text(
              "login"
            ))
        
        
          ],
        ),
      ),
    );
  }
}
