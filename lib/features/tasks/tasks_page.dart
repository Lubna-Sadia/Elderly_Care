import 'package:flutter/material.dart';
import 'package:try1/features/tasks/add_task_box.dart';
import 'package:try1/features/tasks/task_tile.dart';
import 'package:try1/database/tasks_data.dart';

class tasks_page extends StatefulWidget {
  const tasks_page({super.key});

  @override
  State<tasks_page> createState() => _TaskPageState();
}

class _TaskPageState extends State<tasks_page> {
  //text controller
  final _taskController = TextEditingController();

  //list of to do tasks
  List<Map<String, dynamic>> toDoList = [];
  final TaskData taskData = TaskData();

  @override
  void initState() {
    super.initState();
    _initializeDatabase();
  }

  void _initializeDatabase() async {
    await TaskData().database; // Ensures database is initialized
    _loadTasks();
  }

  // Load tasks from database
  void _loadTasks() async {
    final tasks = await taskData.getTasks();
    setState(() {
      toDoList = tasks;
    });
  }

  //checkbox toggle
  void checkBoxChanged(bool? value, int index, int currentStatus) async {
    int newStatus = currentStatus == 0 ? 1 : 0;
    await taskData.updateTask(index, newStatus);
    _loadTasks();
  }

  // create a new task
  void createNewtask() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        //pop up for input
        return add_task_box(
          controller: _taskController,
          onSave: saveNewTask,
          onCancel: cancelTask,
        );
      },
    );
  }

  //save new task
  void saveNewTask() async {
    if (_taskController.text.isNotEmpty) {
      await taskData.insertTask(_taskController.text);
      _taskController.clear();
      _loadTasks();
    }
    Navigator.of(context).pop();
  }

  //cancel task
  void cancelTask() async {
    _taskController.clear();
    Navigator.of(context).pop();
  }

  //delete task
  void deleteTask(BuildContext context, int index) async {
    await taskData.deleteTask(index);
    _loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Tasks',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //add button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        onPressed: createNewtask,
        child: Icon(Icons.add),
      ),

      //body
      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context, index) {
          return TaskTile(
            taskName: toDoList[index]['title'],
            taskCompleted: toDoList[index]['isCompleted'] == 1,
            onChanged:
                (value) => checkBoxChanged(
                  value,
                  toDoList[index]['id'],
                  toDoList[index]['isCompleted'],
                ),
            deleteTask: (context) => deleteTask(context, toDoList[index]['id']),
          );
        },
      ),
    );
  }
}
