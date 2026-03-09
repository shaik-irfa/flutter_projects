// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   TextEditingController namecontroller=TextEditingController();
//   TextEditingController agecontroller=TextEditingController();

//   final supabase = Supabase.instance.client;
//   List<dynamic> doctors=[];


  

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     fetchdoctorsdata();
//   }

//   Future<void> fetchdoctorsdata() async{
//     final res = await supabase.from("doctors").select().order("id");
//     setState(() {
//       doctors=res;
//     });
//   }
  
//   Future<void> adddoctorsdata() async{
//     await supabase.from("doctors").insert({
//       "name":namecontroller.text,
//       "age":int.tryParse(agecontroller.text)
//     });
//     namecontroller.clear();
//     agecontroller.clear();
//     fetchdoctorsdata();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Supabase crud",
//         style: TextStyle(fontSize: 18,
//         fontWeight: FontWeight.bold),),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller:namecontroller ,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     labelText: "name",
//                   ),
//                 ),
//                 SizedBox(height: 20,),
//                 TextFormField(
//                   controller: agecontroller,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     labelText:"age",
            
//                   ),
//                 ),
//                 SizedBox(height: 20,),
//                 ElevatedButton(onPressed: (){
//                   adddoctorsdata();
//                 }, child: 
//                 Text("add"))
//               ],
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: doctors.length,
//               itemBuilder: (context,index){
//                 final doctor= doctors[index];
//                 return ListTile(
//                   title: Text(doctor["name"],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
//                   subtitle: Text("${doctor["age"]}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(onPressed: (){
            
//                       }, icon: Icon(Icons.edit)),
//                       SizedBox(width: 10,),
//                       IconButton(onPressed: (){
            
//                       }, icon: Icon(Icons.delete))
//                     ],
//                   ),
//                 );
//               }),
//           )
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController namecontoller= TextEditingController();
  TextEditingController agecontroller=TextEditingController();
  final supabase=Supabase.instance.client;
  List<dynamic> doctors=[];

  Future<void> fetchdoctorsdata() async{
    final res= await supabase.from("doctors").select().order("id");
    setState(() {
      doctors=res;
    });
  }

  Future<void> adddoctorsdata() async{
    await supabase.from("doctors").insert({
      "name":namecontoller.text,
      "age":agecontroller.text,
    });
    namecontoller.clear();
    agecontroller.clear();
    fetchdoctorsdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Supabasecrud"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextFormField(
                  controller:namecontoller ,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "name",
                  ),
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller:agecontroller ,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "age",
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton(onPressed: (){
                    adddoctorsdata();
                }, child: Text("add"))
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: doctors.length,
              itemBuilder:(context,index){
              final doctor = doctors[index];
              return ListTile(
                title: Text(doctor["name"],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                subtitle: Text("${doctor["age"]}",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  IconButton(onPressed: (){}, icon: Icon(Icons.edit)),
                  SizedBox(width: 10,),
                  IconButton(onPressed: (){}, icon: Icon(Icons.delete)),
                ],
                ),
              );
            }),
          )
        ],
      ),
    );
  }
}