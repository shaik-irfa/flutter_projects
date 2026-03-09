import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController taskcontroler =TextEditingController();
  final Box todoBox = Hive.box('todoBox');
  void addTask(){
    if(taskcontroler.text.isNotEmpty){
      setState(() {
        todoBox.add(taskcontroler.text);
      taskcontroler.clear();
      });
      
    }
  }
  void deleteTask(int index){
    setState(() {
      todoBox.deleteAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    final tasks=todoBox.values.toList();
    return Scaffold(
      appBar: AppBar(
        title: Text("TODO App"),
      ),
      body: Column(
        children: [
          TextFormField(
            controller: taskcontroler,
            decoration: InputDecoration(border: OutlineInputBorder(),
            labelText: "Enter Task",
            hintText: ' eg : mail.com'
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed:() {
            addTask();
            
          }, child: Text("Add")),
          tasks.isEmpty
          ? Center(child: Text("no ToDo tasks"),): Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context,index){

              return ListTile(
                title: Text(tasks[index]),
                trailing: IconButton(onPressed:(){
                  deleteTask(index);
                }, icon: Icon(Icons.delete),color: Colors.red,),
              );
            }),
          ),

        ],
      ),
    );
  }
}