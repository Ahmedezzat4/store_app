import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextfeild extends StatelessWidget {
  CustomTextfeild(
      {this.onChanged,
      this.textInputType,
      this.hintText,
      this.obscureText = false});
  String? hintText;
  TextInputType? textInputType;
  bool obscureText;
  Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: textInputType,
      obscureText: obscureText,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
            borderSide: BorderSide(), borderRadius: BorderRadius.circular(10)),
        enabledBorder: const OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
