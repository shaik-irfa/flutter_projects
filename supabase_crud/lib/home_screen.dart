import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController namecontroller=TextEditingController();
  TextEditingController agecontroller=TextEditingController();

  final supabase = Supabase.instance.client;
  List<dynamic> students = [];
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchstudentdata();
  }

  Future<void> fetchstudentdata() async{
    final res= await supabase.from("students").select().order("id");
    setState(() {
      students=res;
    });

  }
  Future<void> addStudentdata() async{
    await supabase.from("students").insert({
      "name":namecontroller.text,
      "age":int.tryParse(agecontroller.text),
    });   
    namecontroller.clear();
    agecontroller.clear();
    fetchstudentdata();
  }

  Future<void> updateStudentsData(int id,String name,int age) async{
    await supabase
    .from("students")
    .update({"name":name,"age" :age}).eq("id", id);
    fetchstudentdata();
  }

  Future<void> deleteStudentData(int id) async{
    await supabase
    .from("students")
    .delete().eq("id", id);
    fetchstudentdata();
  }

  void updateWidget(Map student){
    TextEditingController   studentnamecontroller= TextEditingController();
    TextEditingController  studentagecontroller= TextEditingController();
    studentnamecontroller.text=student["name"];
    studentagecontroller.text=student["age"].toString();
    showDialog(
      context: context, 
      builder: (context)=>AlertDialog(
        title: Text("Update student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: studentnamecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "name",
              ),
            ),
            SizedBox(height: 10,),
             TextFormField(
              controller: studentagecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "age",
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              updateStudentsData(student["id"], studentnamecontroller.text, int.tryParse(studentagecontroller.text)??0);
              Navigator.pop(context);
            }, child: Text("update")),
          ],
        ),
        actions: [TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("cancel"))],
      ));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Supabase crud"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextFormField(
                  controller: namecontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Name"
                  ),
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: agecontroller,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Age"
                  ),
                ),
                SizedBox(height: 20,),
                ElevatedButton(onPressed:(){
                  addStudentdata();
            
                }, child: Text("Add user"))
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder:(context,index){
              final student = students[index];
              return ListTile(
                title: Text(student["name"],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                subtitle: Text("${student["age"]}",style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  IconButton(onPressed: (){updateWidget(student);}, icon: Icon(Icons.edit)),
                  SizedBox(width: 10,),
                  IconButton(onPressed: (){deleteStudentData(student["id"]);}, icon: Icon(Icons.delete)),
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