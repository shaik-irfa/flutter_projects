import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController dataController = TextEditingController();
  List<String> todoList = [];

  @override
  void initState() {
    super.initState();
    loadTodos(); // Load saved data when the app starts
  }

  // Load todos from SharedPreferences
  Future<void> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      todoList = prefs.getStringList('todos') ?? [];
    });
  }

  // Save todos to SharedPreferences
  Future<void> saveTodos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('todos', todoList);
  }

  // Add a new todo
  void addTodo() {
    final text = dataController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        todoList.add(text);
        dataController.clear();
      });
      saveTodos(); // Save changes
    }
  }

  // Delete a todo
  void deleteTodoAt(int index) {
    setState(() {
      todoList.removeAt(index);
    });
    saveTodos(); // Save changes
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App (SharedPreferences)'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: dataController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter a task',
                hintText: 'e.g., Buy groceries',
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addTodo,
              child: const Text('ADD'),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: todoList.isEmpty
                  ? const Center(
                      child: Text(
                        "Your todo list is empty",
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: todoList.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(todoList[index]),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteTodoAt(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
