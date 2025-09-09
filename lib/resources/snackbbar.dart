import 'package:flutter/material.dart';

showSnackbar(BuildContext context, String title) {
  return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(
      title,
      style: TextStyle(fontSize: 20),
    ),
    backgroundColor: Colors.red,
  ));
}
