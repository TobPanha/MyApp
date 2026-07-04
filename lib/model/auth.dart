import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:myapp/UI/Home/Bottom_menu.dart';

class authController extends GetxController {
  final FirebaseAuth auth = FirebaseAuth.instance;
  var isloading = false.obs;

  void signup(String email, String password, String username) async {
    try {
      isloading.value = true;
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      
      if (user != null) {
        await FirebaseFirestore.instance.collection('User').doc(user.uid).set({
          'user_email': email,
          'user_name': username,
          'user_img': '',
        });
        Get.snackbar("Firebase🔥", "SignUp Successfully");
        Get.offAll(BottomMenu());
      }
    } catch (e) {
      Get.snackbar("Firebase🔥", "SignUp failed: ${e.toString()}");
    } finally {
      isloading.value = false;
    }
  }

  void signIn(String email, String password) async {
    try {
      isloading.value = true;
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Get.snackbar("Firebase🔥", "Login Successfuly");
      Get.to(BottomMenu());
    } catch (e) {
      Get.snackbar("Firebase🔥", "Login failed ${e.toString()}");
    } finally {
      isloading.value = false;
    }
  }

  GoogleSignIn googleSignIn = GoogleSignIn();
  void signingoogle() async {
    try {
      GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        Get.snackbar("Firebase🔥", "Please choose your account!!");
        return;
      }

      GoogleSignInAuthentication googleauth = await googleUser.authentication;
      final credent = GoogleAuthProvider.credential(
        idToken: googleauth.idToken,
        accessToken: googleauth.accessToken,
      );

      UserCredential userCredential = await auth.signInWithCredential(credent);
      User? user = userCredential.user;

      if (user != null) {
        // Save to Firestore if not already saved
        DocumentSnapshot doc = await FirebaseFirestore.instance
            .collection('User')
            .doc(user.uid)
            .get();
        if (!doc.exists) {
          await FirebaseFirestore.instance
              .collection('User')
              .doc(user.uid)
              .set({
                'user_email': user.email,
                'user_name': user.displayName ?? "No Name",
                'user_img': user.photoURL ?? "",
              });
        }

        Get.snackbar(
          " Welcome 👋",
          "Signin success!",
          snackPosition: SnackPosition.BOTTOM,
        );
        Get.offAll(BottomMenu());
      }
    } catch (e) {
      Get.snackbar("Firebase🔥", "${e.toString()}", colorText: Colors.white);
    }
  }

  void resetPassword(String email) async {
  if (email.isEmpty || !email.contains('@')) {
    Get.snackbar(
      "Firebase🔥",
      "Please enter a valid email address",
      colorText: Colors.white,
      backgroundColor: Colors.redAccent,
    );
    return;
  }

  try {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    Get.snackbar(
      "Firebase🔥",
      "Password reset email sent to $email",
      colorText: Colors.white,
      backgroundColor: Colors.green,
    );
    print("Password reset email sent to $email");
  } catch (e) {
    Get.snackbar(
      "Firebase🔥",
      "Reset failed: ${e.toString()}",
      colorText: Colors.white,
      backgroundColor: Colors.redAccent,
    );
    print("Error sending reset email: $e");
  }
}
}
