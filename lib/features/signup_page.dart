import 'package:flutter/material.dart';
import 'package:try1/database/user_data.dart';

class signup_page extends StatefulWidget {
  const signup_page({Key? key}) : super(key: key);

  @override
  State<signup_page> createState() => _SignupPageState();
}

class _SignupPageState extends State<signup_page> {
  //text controllers
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();
  final _diseasesController = TextEditingController();
  final _medicinesController = TextEditingController();
  final _addressController = TextEditingController();
  final _contactsController = TextEditingController();

  //database handling
  final DatabaseHelper dbHelper = DatabaseHelper.instance; // Get DB instance

  //signup method
  Future<void> signUp() async {
    final name = _nameController.text.trim();
    final password = _passwordController.text.trim();
    final age = _ageController.text.trim();
    final diseases = _diseasesController.text.trim();
    final medicines = _medicinesController.text.trim();
    final address = _addressController.text.trim();
    final contacts = _contactsController.text.trim().split(',');

    //check if the fields are filled in
    if (name.isEmpty || password.isEmpty) {
      Future.delayed(
        Duration.zero,
        () => _showDialog("Please enter name and password."),
      );
      return;
    }

    // Check if user already exists
    final existingUsers = await dbHelper.getUser(name, password);
    if (existingUsers.isNotEmpty) {
      _showDialog("User already exists.");
    } else {
      await dbHelper.insertUser({
        'name': name,
        'password': password,
        'age': age,
        'diseases': diseases,
        'medicines': medicines,
        'address': address,
        'contacts': contacts.join(','),
        'last_logged_in': 0,
      });
      _nameController.clear();
      _passwordController.clear();
      _ageController.clear();
      _diseasesController.clear();
      _medicinesController.clear();
      _addressController.clear();
      _contactsController.clear();
      _showDialog("Sign up successful! Please log in.");
    }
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
          'Sign up',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //body
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10),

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

              // age field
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
                      controller: _ageController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Age',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // address field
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
                      controller: _addressController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Address',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // diseases field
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
                      controller: _diseasesController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Diseases (Comma separated)',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // meds field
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
                      controller: _medicinesController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Medicines (Comma separated)',
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // contatcs field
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
                      controller: _contactsController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Emergency Contacts (Comma separated)',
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

              // sign up button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: GestureDetector(
                  onTap: signUp,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Sign Up',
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

              //log in option
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already signed up? ',
                    style: TextStyle(color: Colors.black),
                  ),
                  GestureDetector(
                    onTap:
                        () => Navigator.pushNamed(
                          context,
                          '/login',
                        ), // navigate to log in page
                    child: Text(
                      'Log In',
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
