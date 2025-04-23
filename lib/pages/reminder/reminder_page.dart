import 'package:flutter/material.dart';
import 'package:try1/pages/reminder/add_reminder.dart';
import 'package:try1/pages/reminder/reminder_data.dart';
import 'package:try1/pages/reminder/reminder_tile.dart';

class reminder_page extends StatefulWidget {
  @override
  _RemindersPageState createState() => _RemindersPageState();
}

class _RemindersPageState extends State<reminder_page> {
  List<Map<String, dynamic>> reminders = [];

  @override
  void initState() {
    super.initState();
    _loadReminders();
  }

  Future<void> _loadReminders() async {
    final data = await ReminderData.instance.getReminders();
    setState(() {
      reminders = data;
    });
  }

  void _deleteReminder(BuildContext context, int id) async {
    await ReminderData.instance.deleteReminder(id);
    _loadReminders();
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
          'Medicine Reminders',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //body
      body: ListView.builder(
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          return ReminderTile(
            reminder: reminders[index],
            onDelete:
                (context) => _deleteReminder(context, reminders[index]['id']),
          );
        },
      ),

      //add button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddReminderPage()),
          );
          _loadReminders();
        },
      ),
    );
  }
}
