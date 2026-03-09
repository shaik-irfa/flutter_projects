import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController dataController = TextEditingController();
  final Box todoBox = Hive.box("todoBox");

  void addUser() async{
    if(dataController.text.isNotEmpty){
      setState(() {
        todoBox.add(dataController.text);
      dataController.clear();
        
      });
    }
  }

  void deleteUser(int index) async{
    setState(() {
      todoBox.deleteAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    final tasks = todoBox.values.toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo app"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
              controller: dataController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "enter eg : hiii",
                hintText: "hii my name is shaik irfan"
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              addUser();
        
            }, child: Text("ADD")),
            tasks.isEmpty
            ? Center(child: Text("todo list is empty")) :
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context,index){
                  return ListTile(
                   title: Text(tasks[index]), 
                   trailing: IconButton(onPressed: (){
                    deleteUser(index);
        
                   }, icon: Icon(Icons.delete),color: Colors.red,),
                  );
                }),
            )
          ],
        ),
      ),
    );
  }
}