import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ResetPasswordController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      isLoading.value = true;

      // Re-authenticate user
      User? user = _auth.currentUser;
      if (user == null) {
        Get.snackbar('Error', 'No user is logged in',
            backgroundColor: Colors.redAccent, colorText: Colors.white);
        return;
      }

      // Get current email
      final cred = EmailAuthProvider.credential(
          email: user.email!, password: currentPassword);

      await user.reauthenticateWithCredential(cred);

      // Update password
      await user.updatePassword(newPassword);

      Get.snackbar('Success', 'Password updated successfully',
          backgroundColor: Colors.green, colorText: Colors.white);

    } on FirebaseAuthException catch (e) {
      Get.snackbar('Error', e.message ?? 'Something went wrong',
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    } finally {
      isLoading.value = false;
    }
  }
}
