import 'package:flutter/material.dart';
import 'package:try1/features/reminder/notification_handler.dart';
import 'package:try1/database/reminder_data.dart';

class AddReminderPage extends StatefulWidget {
  @override
  _AddReminderPageState createState() => _AddReminderPageState();
}

class _AddReminderPageState extends State<AddReminderPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dosageController = TextEditingController();
  TimeOfDay _selectedTime = TimeOfDay.now();
  int? _selectedInterval;

  //save reminder
  Future<void> _saveReminder() async {
    if (_nameController.text.isEmpty || _dosageController.text.isEmpty) {
      Future.delayed(
        Duration.zero,
        () => _showDialog("Please enter medicine name and dosage."),
      );
      return;
    }
    if (_selectedInterval == null) {
      Future.delayed(
        Duration.zero,
        () => _showDialog("Please enter interval."),
      );
      return;
    }
    String formattedTime =
        "${_selectedTime.hour}:${_selectedTime.minute.toString().padLeft(2, '0')}";
    int reminderId = await ReminderData.instance.insertReminder({
      'name': _nameController.text,
      'dosage': _dosageController.text,
      'time': formattedTime,
      'interval': _selectedInterval,
    });

    // Convert TimeOfDay to DateTime for scheduling notifications
    DateTime now = DateTime.now();
    DateTime notificationTime = DateTime(
      now.year,
      now.month,
      now.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    await NotificationService().scheduleNotification(
      reminderId,
      "Take ${_nameController.text}",
      _dosageController.text,
      notificationTime,
      _selectedInterval!,
    );

    Navigator.pop(context, true);
  }

  //pop up message
  void _showDialog(String message) {
    if (!mounted) {
      return;
    }
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.deepPurple[100],
          content: Text(
            message,
            style: TextStyle(color: Colors.black, fontSize: 18),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(backgroundColor: Colors.deepPurple),
              child: Text('OK', style: TextStyle(color: Colors.white)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  //interval selection menu
  void _showIntervalMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children:
                [6, 8, 12, 24].map((interval) {
                  return ListTile(
                    title: Text(
                      "$interval hours",
                      style: TextStyle(fontSize: 17),
                    ),
                    onTap: () {
                      setState(() {
                        _selectedInterval = interval;
                      });
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Add Reminder',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //body
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // medicine name field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Text(
                  "Medicine:",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 7),
              //med text input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: TextField(
                      textCapitalization: TextCapitalization.words,
                      controller: _nameController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter Medicine Name',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // dosage field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Text(
                  "Dosage:",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 7),
              //dosage text input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: TextField(
                      textCapitalization: TextCapitalization.sentences,
                      controller: _dosageController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter Dosage',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // time picker field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Text(
                  "Time:",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 7),
              //time picker
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: GestureDetector(
                  onTap: () async {
                    TimeOfDay? pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (pickedTime != null) {
                      setState(() {
                        _selectedTime = pickedTime;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: 20.0,
                      bottom: 13,
                      top: 13,
                    ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    //text
                    child: Text(
                      _selectedTime.format(context).toString(),
                      style: TextStyle(color: Colors.black87, fontSize: 16),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Interval field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Text(
                  "Interval:",
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 7),
              // Interval selection container
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: GestureDetector(
                  onTap: () {
                    _showIntervalMenu(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.only(
                      left: 20.0,
                      bottom: 13,
                      top: 13,
                    ),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _selectedInterval != null
                          ? "$_selectedInterval hours"
                          : "Enter Interval",
                      style: TextStyle(color: Colors.black87, fontSize: 16),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 50),

              // save button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: GestureDetector(
                  onTap: _saveReminder,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Save',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
