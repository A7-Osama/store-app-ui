import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    super.key,
    this.txtInput,
    this.hinText,
    this.onChange,
  });

  final TextInputType? txtInput;
  final String? hinText;
  final Function(String)? onChange;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: txtInput,
      onChanged: onChange,
      style: TextStyle(color: Colors.black),
      decoration: InputDecoration(
        hintText: hinText,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.orange,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.orange,
            width: 2,
            style: BorderStyle.solid,
          ),
        ),
      ),
    );
  }
}
