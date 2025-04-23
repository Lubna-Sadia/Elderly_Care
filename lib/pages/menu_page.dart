import 'package:flutter/material.dart';

class menu_page extends StatelessWidget {
  const menu_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.deepPurple,
        elevation: 0,
        automaticallyImplyLeading: false,
        // actions: [
        //   IconButton(icon: const Icon(Icons.logout_rounded), onPressed: () {}),
        // ],
        centerTitle: true,
        title: const Text(
          'Elderly Care',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
        ),
      ),

      //body
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10),

              //med reminders option
              GestureDetector(
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      '/reminder',
                    ), //navigate to reminder page
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[100],
                    border: Border.all(color: Colors.deepPurple),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.only(
                    top: 25,
                    bottom: 25,
                    left: 72,
                    right: 72,
                  ),
                  child: Column(
                    children: [
                      // reminder icon
                      Image.asset(
                        'lib/images/med_reminder_icon.png',
                        height: 100,
                      ),

                      SizedBox(height: 15),
                      //reminder text
                      Text(
                        'Medicine Reminder',
                        style: TextStyle(
                          color: Colors.black,
                          //fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),

              // tasks option
              GestureDetector(
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      '/tasks',
                    ), //navigate to health log page
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[100],
                    border: Border.all(color: Colors.deepPurple),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.only(
                    top: 25,
                    bottom: 25,
                    left: 95,
                    right: 95,
                  ),
                  child: Column(
                    children: [
                      // health log icon
                      Image.asset('lib/images/tasks icon.png', height: 100),

                      SizedBox(height: 15),
                      //health log text
                      Text(
                        'Manage Tasks',
                        style: TextStyle(
                          color: Colors.black,
                          //fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),

              // edit profile option
              GestureDetector(
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      '/edit_profile',
                    ), //navigate to edit profile page
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[100],
                    border: Border.all(color: Colors.deepPurple),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.only(
                    top: 25,
                    bottom: 25,
                    left: 110,
                    right: 110,
                  ),
                  child: Column(
                    children: [
                      // edit profile icon
                      Image.asset('lib/images/profile icon.png', height: 100),

                      SizedBox(height: 15),
                      //edit profile text
                      Text(
                        'Edit Profile',
                        style: TextStyle(
                          color: Colors.black,
                          //fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),

              // help option
              GestureDetector(
                onTap:
                    () => Navigator.pushNamed(
                      context,
                      '/help',
                    ), //navigate to help page
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red[100],
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.only(
                    top: 25,
                    bottom: 25,
                    left: 110,
                    right: 110,
                  ),
                  child: Column(
                    children: [
                      // help icon
                      Image.asset('lib/images/help icon.png', height: 100),

                      SizedBox(height: 15),
                      //help text
                      Text(
                        'Help!',
                        style: TextStyle(
                          color: Colors.black,
                          //fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
