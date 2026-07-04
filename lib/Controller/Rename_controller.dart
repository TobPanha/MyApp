import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Renamecontroller extends GetxController {
  var isLoading = false.obs;

  Future<void> renameUser(String newName, String password, String confirmPassword) async {
    final user = FirebaseAuth.instance.currentUser!;
    isLoading.value = true;

    try {
      if (newName.isEmpty) {
        Get.snackbar("Error", "Username cannot be empty",
            backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      if (password.isNotEmpty || confirmPassword.isNotEmpty) {
        if (password != confirmPassword) {
          Get.snackbar("Error", "Passwords do not match",
              backgroundColor: Colors.red, colorText: Colors.white);
          return;
        }

        // Re-authenticate before updating password
        final credential = EmailAuthProvider.credential(
          email: user.email!,
          password: password,
        );

        await user.reauthenticateWithCredential(credential);
        await user.updatePassword(confirmPassword);
      }

      // Update Firestore username
      await FirebaseFirestore.instance
          .collection('User')
          .doc(user.uid)
          .update({'user_name': newName});

      Get.snackbar("Success", "Profile updated successfully",
          backgroundColor: Colors.green, colorText: Colors.white);
    } catch (e) {
      Get.snackbar("Error", e.toString(),
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}