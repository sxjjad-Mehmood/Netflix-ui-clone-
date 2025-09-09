import 'package:flutter/material.dart';
import 'package:netflix_clone/resources/button.dart';
import 'package:netflix_clone/resources/snackbbar.dart';
import 'package:netflix_clone/resources/textfield.dart';
import 'package:netflix_clone/services/authentication.dart';

import 'Login.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController usercontroller = TextEditingController();

  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    usercontroller.dispose();
  }

  void signup() async {
    String res = await serviceauth().signup(
        email: emailcontroller.text,
        password: passwordcontroller.text,
        name: usercontroller.text);
    if (res == 'success') {
      setState(() {});
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => loginscreen()));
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
              controller: usercontroller,
              text: 'Enter user name',
            ),
            textfield(
              controller: emailcontroller,
              text: 'Email or phone number',
            ),
            textfield(
              controller: passwordcontroller,
              text: 'password',
            ),
            btn(ontab: signup, text: "Sign UP"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have account ?",
                    style: TextStyle(color: Colors.white54, fontSize: 18)),
                InkWell(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => loginscreen()));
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
    );
  }
}
