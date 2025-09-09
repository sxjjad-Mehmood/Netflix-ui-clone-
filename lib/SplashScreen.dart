import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:netflix_clone/Login.dart';
import 'package:netflix_clone/nav_bar.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 6), () {
      _checkUserLoggedIn();
    });
  }

  void _checkUserLoggedIn() {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // User is logged in, go to Home/NavBar screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const navbar()),
      );
    } else {
      // User is not logged in, go to Login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const loginscreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: Lottie.asset("assets/netflixanimation.json")));
  }
}
