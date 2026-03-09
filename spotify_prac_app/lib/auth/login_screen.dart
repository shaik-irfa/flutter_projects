import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController usernamecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  bool isLoading = false;

  Future<void> loginUser() async {
    final username = usernamecontroller.text.trim();
    final password = passwordcontroller.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter username & password")),
      );
      return;
    }

    setState(() => isLoading = true);

    const String url = "https://apis.ccbp.in/login";
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );

    print("STATUS: ${response.statusCode}");
    print("RESPONSE: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data.containsKey("jwt_token")) {
        final jwtToken = data["jwt_token"];

        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("jwt_token", jwtToken);

        // ⭐ VERY IMPORTANT (prevents “No GoRouter found in context” crash)
        if (!mounted) return;

        context.go('/featured-playlists');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Invalid username or password")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Server error. Try again later")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            "https://wallpaperaccess.com/full/8711379.jpg",
            fit: BoxFit.cover,
          ),
          Container(color: Colors.black.withOpacity(0.5)),

          Center(
            child: Container(
              width: 320,
              height: 420,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.black.withOpacity(0.55),
              ),
              child: Column(
                children: [
                  const Icon(Icons.graphic_eq, color: Colors.greenAccent, size: 48),
                  const SizedBox(height: 12),
                  const Text(
                    "Spotify Remix",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 25),

                  _buildLabel("Username"),
                  _buildTextField(usernamecontroller, false),

                  const SizedBox(height: 12),
                  _buildLabel("Password"),
                  _buildTextField(passwordcontroller, true),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: isLoading ? null : loginUser,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            "Login",
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, bool isPass) {
    return TextFormField(
      controller: controller,
      obscureText: isPass,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        prefixIcon: isPass ? const Icon(Icons.lock) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }
}
















































// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:spotify_prac_app/home/home_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
// TextEditingController usernamecontroller = TextEditingController();
// TextEditingController passwordcontroller  = TextEditingController();

//   Future<void> loginUser () async{
//     final username = usernamecontroller.text;
//     final password = passwordcontroller.text;

//     String Url = "https://apis.ccbp.in/login"; 
//     var response = await http.post(
//       Uri.parse(Url),
//       headers: { "Content-Type": "application/json" },
//       body: jsonEncode({
//         'username' : username,
//         'password' :password,
//       }
//       )
//     );
//     print("STATUS: ${response.statusCode}");
//     print("RESPONSE: ${response.body}");
    
//     if(response.statusCode == 200){
//       var data = jsonDecode(response.body); 
//       if (data.containsKey("jwt_token")) {
//         final jwt_token = data['jwt_token'];
//         SharedPreferences prefs = await SharedPreferences.getInstance();
//         await prefs.setString("jwt_token", jwt_token);
//         // login success
        
//         context.go('/featured-playlists');
//       }else{
//         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid username and password")));
//       }
//     }else{
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("server error")));
//     }
// }




// @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//  Future<void> checklogin() async{
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   String? token = prefs.getString("jwt_token");
//   if(token !=null){
//     context.go('/featured-playlists');

//   }
//  }
  
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           Image.network(
//             'https://wallpaperaccess.com/full/8711379.jpg',
//               fit: BoxFit.cover,
//               alignment: Alignment.center,
//             ),
//             Container(color: Colors.black.withOpacity(0.5),),

//             Center(
//               child: Container(
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.all(Radius.circular(20)),
//                   color: Colors.black.withOpacity(0.5),

//                 ),
//               width: 320,
//               height: 420,
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       const Icon(Icons.graphic_eq, color: Colors.greenAccent, size: 48),
//                       const SizedBox(height: 12),
//                       Center(
//                         child: Text("Spotify Remix",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 30,
//                           fontWeight: FontWeight.bold,
//                         ),),
//                       ),
//                       SizedBox(height: 20,),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text("Username",style:TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold
//                         ) ,),
//                       ),
//                       SizedBox(height: 10,),
//                       TextFormField(
//                         controller: usernamecontroller,
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           border: OutlineInputBorder()
//                         ),
//                       ),
//                       SizedBox(height: 10,),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text("Password",style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold
//                         ),),
//                       ),
//                       SizedBox(height: 10,),

//                       TextFormField(
//                         controller: passwordcontroller,
//                         obscureText: true,
//                         decoration: InputDecoration(
//                           prefixIcon: Icon(Icons.lock),
//                           filled: true,
//                           fillColor: Colors.white,
//                           border: OutlineInputBorder()
//                         ),
//                       ),
//                       SizedBox(height: 20,),
//                       Center(
//                         child: ElevatedButton(onPressed: (){
//                           loginUser();
//                         },style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.greenAccent ,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10)
//                           )
//                         ), child: Text("login",
//                         style: TextStyle(
//                           fontSize: 20,
//                           color: Colors.white,
                          
//                         ),),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }