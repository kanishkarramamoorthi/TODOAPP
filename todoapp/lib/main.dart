import 'package:flutter/material.dart'; 
void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: TodoApp()));
}
class TodoApp extends StatefulWidget {
  State<TodoApp> createState() => _TodoAppState();
}
class _TodoAppState extends State<TodoApp> {
  TextEditingController task = TextEditingController();
  List<String> tasks = [];
  void addTask() {
    if (task.text.isNotEmpty) {
    setState(() {
    tasks.add(task.text);
    });
    task.clear();
    }
  }
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Todo App")),
      body: Column(
        children: [
          TextField(
            controller: task,
            decoration: InputDecoration(hintText: "Enter your task"),
          ),
          ElevatedButton(onPressed: addTask, child: Text("Add Task")),
          Expanded(
          child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
          return ListTile(
          title: Text(tasks[index]),
               trailing: IconButton(
               icon: Icon(Icons.delete),
               onPressed: () {
                deleteTask(index);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
