import 'package:flutter/material.dart';

class Mytextfield extends StatelessWidget {

  final controller;
  final String labelText;
  final String hintText;
  final bool obscure;

  const Mytextfield({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controller,
    required this.obscure,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0, horizontal: 25),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
            labelText: labelText,
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey[500]),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white)
            ),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade400)
            ),
            fillColor: Colors.grey.shade200,
            filled: true
        ),
      ),
    );
  }
}
