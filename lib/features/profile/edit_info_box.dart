import 'package:flutter/material.dart';
import 'package:try1/features/profile/buttons.dart';

//  ignore: must_be_immutable
class edit_info_box extends StatelessWidget {
  final int type;
  final TextEditingController controller;
  final VoidCallback onSave;
  final String hint;

  const edit_info_box({
    super.key,
    required this.type,
    required this.controller,
    required this.hint,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.deepPurple[100],
      content: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //get input
            TextField(
              textCapitalization:
                  type == 1
                      ? TextCapitalization.words
                      : type == 2
                      ? TextCapitalization.sentences
                      : TextCapitalization.none,
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: Color.fromRGBO(179, 157, 219, 1),
                  ),
                ),
                hintText: hint,
              ),
            ),

            //buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                //save button
                buttons(text: "Save", onPressed: onSave),
                const SizedBox(width: 10),
                //cancel button
                buttons(
                  text: "Cancel",
                  onPressed: () {
                    controller.clear();
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
