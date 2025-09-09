import 'package:flutter/material.dart';

class textfield extends StatelessWidget {
  TextEditingController controller = TextEditingController();

  String? text;
  bool? ispass = false;
  textfield(
      {super.key, required this.controller, this.ispass, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(15),
      child: TextField(
        controller: controller,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
            fillColor: Colors.grey.shade900,
            filled: true,
            hintText: text,
            hintStyle: TextStyle(color: Colors.white54),
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            focusedBorder:
                OutlineInputBorder(borderSide: BorderSide(color: Colors.red))),
      ),
    );
  }
}
