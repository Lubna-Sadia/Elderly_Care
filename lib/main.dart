import 'package:flutter/material.dart';
import 'package:try1/features/home_page.dart';
import 'package:try1/features/reminder/notification_handler.dart';
import 'package:try1/database/reminder_data.dart';
import 'package:try1/features/reminder/reminder_page.dart';
import 'package:try1/database/user_data.dart';
import 'package:try1/database/tasks_data.dart';
import 'package:try1/features/signup_page.dart';
import 'package:try1/features/login_page.dart';
import 'package:try1/features/sos/help_page.dart';
import 'package:try1/features/menu_page.dart';
import 'package:try1/features/tasks/tasks_page.dart';
import 'package:try1/features/profile/edit_profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensures database loads before app starts
  //await deleteDatabase(join(await getDatabasesPath(), 'my_database.db')); // Deletes old DB
  await DatabaseHelper
      .instance
      .database; // Initializes user profile database before the app starts
  await TaskData().database; // Initializes tasks database before the app starts
  await ReminderData
      .instance
      .database; // Initializes reminders database before the app starts
  await NotificationService()
      .init(); //Initializes notification service before the app starts
  runApp(ElderlyAssistApp());
}

class ElderlyAssistApp extends StatelessWidget {
  const ElderlyAssistApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      initialRoute: '/', // Default route
      routes: {
        '/': (context) => home_page(), // route to home page
        '/signup': (context) => signup_page(), // route to the signup page
        '/login': (context) => login_page(), // route to the login page
        '/menu': (context) => menu_page(), // route to the menu page
        '/help': (context) => help_page(), // route to the help page
        '/reminder': (context) => reminder_page(), // route to the reminder page
        '/tasks': (context) => tasks_page(), // route to the manage tasks page
        '/edit_profile':
            (context) => edit_profile_page(), // route to the edit profile page
      },
    );
  }
}
