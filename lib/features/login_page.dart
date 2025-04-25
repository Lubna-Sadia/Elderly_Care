import 'package:flutter/material.dart';
import 'package:try1/database/user_data.dart';

class login_page extends StatefulWidget {
  const login_page({Key? key}) : super(key: key);

  @override
  State<login_page> createState() => _LoginPageState();
}

class _LoginPageState extends State<login_page> {
  //text controllers
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();

  //database handling
  final DatabaseHelper dbHelper = DatabaseHelper.instance; // Get DB instance

  //log in method
  Future<void> logIn() async {
    final name = _nameController.text.trim();
    final password = _passwordController.text.trim();

    //check if fields are filled up
    if (name.isEmpty || password.isEmpty) {
      _showDialog("Please enter both username and password.");
      return;
    }
    final user = await dbHelper.getUser(name, password);

    if (user.isNotEmpty) {
      // Reset last_logged_in for all users to 0
      await dbHelper.resetLastLoggedIn();

      // Mark this user as last logged-in
      await dbHelper.updateUser(user[0]['id'], {'last_logged_in': 1});

      // Navigate to Menu Page after successful login
      if (!mounted) return;
      _nameController.clear();
      _passwordController.clear();
      Navigator.pushNamed(context, '/menu');
    } else {
      _showDialog("Invalid username or password.");
    }
  }

  //pop up message
  void _showDialog(String message) {
    if (!mounted) {
      return;
    }
    ;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Log In',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //body
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50),

              // Username text field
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
                        hintText: 'User Name',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // password field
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
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Password',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),

              // login button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: GestureDetector(
                  onTap: logIn,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Log In',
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
              SizedBox(height: 15),

              //sign up option
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('New here? ', style: TextStyle(color: Colors.black)),
                  GestureDetector(
                    onTap:
                        () => Navigator.pushNamed(
                          context,
                          '/signup',
                        ), //navigate to signup page
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        color: Colors.deepPurpleAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
