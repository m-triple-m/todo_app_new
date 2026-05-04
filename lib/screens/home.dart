import 'package:flutter/material.dart';
import 'package:todo_app/screens/add_task.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List taskList = [
    {'title': 'Learn dart', 'completed': false},
    {'title': 'Learn flutter', 'completed': false},
    {'title': 'Learn firebase', 'completed': false},
  ];

  final TextEditingController _myController = TextEditingController();

  void showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: AddTask(
          controller: _myController,
          onAdd: onAdd,
          onCancel: onCancel,
        ),
      ),
    );
  }

  void onAdd() {
    setState(() {
      taskList.add({'title': _myController.text, 'completed': false});
    });
    _myController.clear();
    Navigator.pop(context);
  }

  void onCancel() {
    Navigator.pop(context);
  }

  void onDelete(int index) {
    setState(() {
      taskList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo App')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 30),
              Text(
                'Todo App',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) => ListTile(
                    leading: Checkbox(
                      value: taskList[index]['completed'],
                      onChanged: (value) => {
                        setState(() {
                          taskList[index]['completed'] = value!;
                        }),
                      },
                    ),
                    title: Text(
                      taskList[index]['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    trailing: GestureDetector(
                      child: Icon(Icons.delete, color: Colors.red),
                      onTap: () => {onDelete(index)},
                    ),
                  ),
                  itemCount: taskList.length,
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddTaskDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}
