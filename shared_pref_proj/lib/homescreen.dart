// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Homescreen extends StatefulWidget {
//   const Homescreen({super.key});

//   @override
//   State<Homescreen> createState() => _HomescreenState();
// }

// class _HomescreenState extends State<Homescreen> {
//   var username="";
//   var Password="";
// void getUser() async{
//   final prefs = await SharedPreferences.getInstance();
//   setState(() {
//     username=prefs.getString("username") ?? "dfgh";
//   Password=prefs.getString("Password") ?? "sdfghj";
    
//   });
// }

// @override
// void initState() {
//     // TODO: implement initState
//     super.initState();
//     getUser();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("HOME SCREEN"),
//       ),
//       body: Card(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text("THE SAVE DATA BY SHARED PREFERENCES ARE:"),
//               SizedBox(height: 20,),
//               Text(username,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
//               SizedBox(height: 20,),
//               Text(Password,style:TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  var username="";
  var Password="";
  void getUser() async{
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username=  prefs.getString("username") ?? "hgfghj";
      username = prefs.getString("Password") ?? "jhgfgh";
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUser();
  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("home screen"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
              Text("given input textts are "),
              SizedBox(height: 10,),
              Text(username,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Text(Password,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}