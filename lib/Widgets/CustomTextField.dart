import 'package:flutter/material.dart';

class CustomTextfeild extends StatelessWidget {
   CustomTextfeild({super.key, required this.controller, required this.Label, required this.hint, required this.isvaild, required this.prefix, required this.ispasw});
  final TextEditingController controller;
  final String Label;
  final String hint;
  final FormFieldValidator<String> isvaild;
  final IconData prefix;
  final bool ispasw;
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      controller:controller ,
      obscureText: ispasw,
      validator: isvaild,
      decoration: InputDecoration(
        label: Text(Label),
        hint: Text(hint),
        prefixIcon: Icon(prefix),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

        )
      ),
    );
  }
}