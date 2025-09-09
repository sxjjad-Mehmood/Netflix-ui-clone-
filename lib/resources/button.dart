import 'package:flutter/material.dart';

class btn extends StatelessWidget {
  final VoidCallback ontab;
  String? text;
  btn({super.key, required this.ontab, required this.text});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontab,
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Container(
          height: 50,
          decoration: ShapeDecoration(
              color: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.white))),
          child: Center(
            child: Text(
              text!,
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
