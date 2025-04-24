import 'package:flutter/material.dart';
import 'package:try1/features/sos/sos_handler.dart';
import 'package:try1/database/user_data.dart';

class help_page extends StatefulWidget {
  const help_page({super.key});

  @override
  State<help_page> createState() => _HelpPageState();
}

class _HelpPageState extends State<help_page> {
  //get info
  int? id;
  int userId = -1;
  String? name;
  String user_name = '';
  String? age;
  String? address;
  String? diseases;
  String? meds;
  String? contacts;

  final DatabaseHelper dbHelper = DatabaseHelper.instance; // Get DB instance

  @override
  void initState() {
    super.initState();
    getData();
  }

  // get data & send sos message
  void getData() async {
    int? fetchedId = await dbHelper.getLastLoggedInUserId();
    if (fetchedId != null) {
      userId = fetchedId;
    }

    List<dynamic> results = await Future.wait([
      dbHelper.getUserName(userId),
      dbHelper.getUserAge(userId),
      dbHelper.getUserAddress(userId),
      dbHelper.getUserDiseases(userId),
      dbHelper.getUserMedicines(userId),
      dbHelper.getUserContacts(userId),
    ]);

    setState(() {
      user_name = results[0] ?? '';
      age = results[1] ?? '';
      address = results[2] ?? '';
      diseases = results[3] ?? '';
      meds = results[4] ?? '';
      contacts = results[5] ?? '';
    });

    // Send SOS after data is loaded
    if (contacts != null && contacts!.trim().isNotEmpty) {
      String result = await SOSHandler.sendSOS(
        userName: user_name,
        contactString: contacts!,
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result == 'success'
                  ? 'SOS message sent to emergency contacts.'
                  : result,
            ),
            backgroundColor:
                result == 'success' ? Colors.green[400] : Colors.red[300],
          ),
        );
      }
    }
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
          'Emergency Info',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //body
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 25),
            //show name
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //show current info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          "Name: $user_name",
                          style: TextStyle(fontSize: 19),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //show age //
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //show current info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          "Age: $age",
                          style: TextStyle(fontSize: 19),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //show address
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //show current info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          "Address: $address",
                          style: TextStyle(fontSize: 19),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //show diseases
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //show current info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          "Diseases: $diseases",
                          style: TextStyle(fontSize: 19),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //show meds
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //show current info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          "Medicines: $meds",
                          style: TextStyle(fontSize: 19),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //show contacts//
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //show current info
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          "Emergency Contacts: $contacts",
                          style: TextStyle(fontSize: 19),
                        ),
                      ),
                    ), // //
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // live location button
            /*Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'Share Location',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ),*/
          ],
        ),
      ),
    );
  }
}
