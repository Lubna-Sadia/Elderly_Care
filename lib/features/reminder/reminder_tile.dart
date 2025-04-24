import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ReminderTile extends StatelessWidget {
  final Map<String, dynamic> reminder;
  final Function(BuildContext)? onDelete;

  ReminderTile({required this.reminder, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          children: [
            SlidableAction(
              onPressed: onDelete,
              icon: Icons.delete,
              backgroundColor: const Color.fromRGBO(222, 104, 104, 1),
              borderRadius: BorderRadius.circular(12),
            ),
          ],
        ),

        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15.0),
          decoration: BoxDecoration(
            color: Colors.deepPurple[100],
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4,
                offset: Offset(2, 2), // Slight shadow for elevation effect
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${reminder['name']}",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                ),
              ),
              Text(
                "Dosage: ${reminder['dosage']}",
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),

              Text(
                "Time: ${reminder['time']}  |  Interval: ${reminder['interval']} hrs",
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
