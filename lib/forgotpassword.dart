import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/Login.dart';
import 'package:netflix_clone/resources/snackbbar.dart';
import 'package:netflix_clone/resources/textfield.dart';

class forgotscreen extends StatefulWidget {
  const forgotscreen({super.key});

  @override
  State<forgotscreen> createState() => _forgotscreenState();
}

class _forgotscreenState extends State<forgotscreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Expanded(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(
                height: 50,
              ),
              Text(
                "Update password with Email",
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
              SizedBox(
                height: 200,
              ),
              textfield(
                controller: email,
                text: 'Enter a Email',
              ),
              InkWell(
                onTap: () async {
                  await auth
                      .sendPasswordResetEmail(email: email.text)
                      .then((value) {
                    showSnackbar(context,
                        "We have send you password reset link in your email");
                  }).onError((error, Staktrace) {
                    showSnackbar(context, error.toString());
                  });
                },
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Container(
                    height: 50,
                    decoration: ShapeDecoration(
                        color: Colors.red,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.black))),
                    child: Center(
                      child: Text(
                        "Reset Passsword",
                        style: TextStyle(color: Colors.black, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Move to Netflix ?",
                      style: TextStyle(color: Colors.white54, fontSize: 18)),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => loginscreen()));
                    },
                    child: Text(
                      "Login now.",
                      style: TextStyle(color: Colors.grey, fontSize: 18),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
