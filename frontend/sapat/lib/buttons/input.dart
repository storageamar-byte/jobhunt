import 'package:flutter/material.dart';

class AppFormTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String prefixText;
  final bool obscureText;
  final TextInputType keyboardType;

  const AppFormTextField({
    Key? key,
    required this.label,
    required this.controller,
    this.prefixText = '',
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        // f2f2f2
        fillColor: Color(0xfff2f2f2),
        filled: true,
        labelText: label,
        prefixText: prefixText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xfff2f2f2)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xfff2f2f2)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xfff2f2f2)),
        ),
      ),
    );
  }
}
