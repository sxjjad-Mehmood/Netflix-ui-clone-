import 'package:flutter/material.dart';
import 'package:netflix_clone/forgotpassword.dart';
import 'package:netflix_clone/nav_bar.dart';
import 'package:netflix_clone/resources/button.dart';
import 'package:netflix_clone/resources/snackbbar.dart';
import 'package:netflix_clone/resources/textfield.dart';
import 'package:netflix_clone/services/authentication.dart';
import 'package:netflix_clone/signup.dart';

class loginscreen extends StatefulWidget {
  const loginscreen({super.key});

  @override
  State<loginscreen> createState() => _loginscreenState();
}

class _loginscreenState extends State<loginscreen> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
  }

  void login() async {
    String res = await serviceauth().loginuser(
        email: emailcontroller.text, password: passwordcontroller.text);
    if (res == "success") {
      setState(() {});
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => navbar()));
    } else {
      setState(() {});
      showSnackbar(context, res);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Container(
          color: Colors.black,
          height: 100,
          child: Image.asset("assets/netflix.jpg"),
        ),
      ),
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 200,
            ),
            textfield(
              controller: emailcontroller,
              text: 'Email or phone number',
            ),
            textfield(
              controller: passwordcontroller,
              text: 'password',
            ),
            btn(ontab: login, text: "Sign In"),
            TextButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => forgotscreen()));
                },
                child: Text(
                  "Forgot Password?",
                  style: TextStyle(color: Colors.grey, fontSize: 18),
                )),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("New to Netflix ?",
                    style: TextStyle(color: Colors.white54, fontSize: 18)),
                InkWell(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => signup()));
                  },
                  child: Text(
                    "Sign up now.",
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
