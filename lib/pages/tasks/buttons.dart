import 'package:flutter/material.dart';

// ignore: must_be_immutable
class buttons extends StatelessWidget {
  final String text;
  VoidCallback onPressed;
  buttons({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: Colors.deepPurple,
      child: Text(text, style: TextStyle(color: Colors.white)),
    );
  }
}
