import 'package:flutter/material.dart';

class MyTextFormField extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String text;

  const MyTextFormField(
      {
        super.key,
        required this.onChanged,
        required this.text
      }
      );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: text,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(14))
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(color: Colors.black)
          ),
          focusedBorder:OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(color: Colors.blue))
      ),
      onChanged: onChanged,
      validator: (value) {
        if (value!.isEmpty) { return "Please Write Something";}
        return null;
      }

    );
  }
}
