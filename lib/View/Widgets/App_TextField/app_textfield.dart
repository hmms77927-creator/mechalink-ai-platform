import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String text;
  final IconData icons;
  const CustomTextfield({super.key, required this.controller, required this.text, required this.icons});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
                   
        ),
        hint: Text(text),
        prefixIcon: Icon(icons),
      ),
    );
  }
}
