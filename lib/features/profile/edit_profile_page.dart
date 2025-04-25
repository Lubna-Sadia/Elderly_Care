import 'package:flutter/material.dart';
import 'package:try1/features/profile/edit_info_box.dart';
import 'package:try1/database/user_data.dart';

class edit_profile_page extends StatefulWidget {
  const edit_profile_page({super.key});

  @override
  State<edit_profile_page> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<edit_profile_page> {
  //text controller
  final _ageController = TextEditingController();
  final _diseasesController = TextEditingController();
  final _medsController = TextEditingController();
  final _addressController = TextEditingController();
  final _contactsController = TextEditingController();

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
  }

  // edit age
  void editAge() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        //pop up for input
        return edit_info_box(
          type: 2,
          controller: _ageController,
          hint: "Enter new age",
          onSave: updateAge,
        );
      },
    );
  }

  void updateAge() async {
    if (_ageController.text.isNotEmpty) {
      await dbHelper.updateUserAge(userId, _ageController.text);
      _ageController.clear();
      String? newAge = await dbHelper.getUserAge(userId);
      setState(() {
        age = newAge;
      });
    }
    Navigator.of(context).pop();
  }

  // edit address
  void editAddress() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        //pop up for input
        return edit_info_box(
          type: 1,
          controller: _addressController,
          hint: "Enter new adress",
          onSave: updateAddress,
        );
      },
    );
  }

  void updateAddress() async {
    if (_addressController.text.isNotEmpty) {
      await dbHelper.updateUserAddress(userId, _addressController.text);
      _addressController.clear();
      String? newAddress = await dbHelper.getUserAddress(userId);
      setState(() {
        address = newAddress;
      });
    }
    Navigator.of(context).pop();
  }

  // edit diseases
  void editDiseases() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        //pop up for input
        return edit_info_box(
          type: 2,
          controller: _diseasesController,
          hint: "Enter new diseases",
          onSave: updateDiseases,
        );
      },
    );
  }

  void updateDiseases() async {
    if (_diseasesController.text.isNotEmpty) {
      await dbHelper.updateUserDiseases(userId, _diseasesController.text);
      _diseasesController.clear();
      String? newDiseases = await dbHelper.getUserDiseases(userId);
      setState(() {
        diseases = newDiseases;
      });
    }
    Navigator.of(context).pop();
  }

  // edit meds
  void editMeds() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        //pop up for input
        return edit_info_box(
          type: 1,
          controller: _medsController,
          hint: "Enter new medicines",
          onSave: updateMeds,
        );
      },
    );
  }

  void updateMeds() async {
    if (_medsController.text.isNotEmpty) {
      await dbHelper.updateUserMedicines(userId, _medsController.text);
      _medsController.clear();
      String? newMeds = await dbHelper.getUserMedicines(userId);
      setState(() {
        meds = newMeds;
      });
    }
    Navigator.of(context).pop();
  }

  // edit contacts //
  void editContact() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        //pop up for input
        return edit_info_box(
          type: 2,
          controller: _contactsController,
          hint: "Enter new contacts",
          onSave: updateContact,
        );
      },
    );
  }

  void updateContact() async {
    if (_contactsController.text.isNotEmpty) {
      await dbHelper.updateUserContacts(userId, _contactsController.text);
      _contactsController.clear();
      String? newContact = await dbHelper.getUserContacts(userId);
      setState(() {
        contacts = newContact;
      });
    }
    Navigator.of(context).pop();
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
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),

      //body
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //show name
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(user_name, style: TextStyle(fontSize: 27)),
                ),
              ),
            ),
            SizedBox(height: 25),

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
                    //edit button (icon)
                    GestureDetector(
                      onTap: editAge, //
                      child: Icon(Icons.edit_outlined, color: Colors.black),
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
                    //edit button (icon)
                    GestureDetector(
                      onTap: editAddress,
                      child: Icon(Icons.edit_outlined, color: Colors.black),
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
                    //edit button (icon)
                    GestureDetector(
                      onTap: editDiseases,
                      child: Icon(Icons.edit_outlined, color: Colors.black),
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
                    //edit button (icon)
                    GestureDetector(
                      onTap: editMeds,
                      child: Icon(Icons.edit_outlined, color: Colors.black),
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
                    //edit button (icon)
                    GestureDetector(
                      onTap: editContact, //
                      child: Icon(Icons.edit_outlined, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
