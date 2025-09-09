import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class serviceauth {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth Auth = FirebaseAuth.instance;
  Future<String> signup({
    required String email,
    required String password,
    required String name,
  }) async {
    String res = "Some error occured";
    try {
      UserCredential credential = await Auth.createUserWithEmailAndPassword(
          email: email, password: password);
      await firestore.collection("users").doc(credential.user!.uid).set(
          {'name': name, 'password': password, 'uid': credential.user!.uid});
      res = 'success';
    } catch (e) {
      return e.toString();
    }
    return res;
  }

  Future<String> loginuser({
    required String email,
    required String password,
  }) async {
    String res = "Some error is occured";
    try {
      if (email.isNotEmpty || password.isNotEmpty) {
        await Auth.signInWithEmailAndPassword(email: email, password: password);
        res = "success";
      } else {
        res = "please enter all fields";
      }
    } catch (e) {
      return e.toString();
    }
    return res;
  }

  Future<void> signout() async {
    await Auth.signOut();
  }
}
