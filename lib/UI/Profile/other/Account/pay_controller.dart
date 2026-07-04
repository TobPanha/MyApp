import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/DB/memberDB.dart';
import 'package:myapp/UI/Home/Bottom_menu.dart';
import 'package:myapp/UI/Profile/other/Account/member_controller.dart';

class Paycontroller extends GetxController {
  var selectedMethod = ''.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  String? membershipType;
  String? price;

  void setPaymentMethod(String method) => selectedMethod.value = method;

  void makePayment(BuildContext context) {
    if (selectedMethod.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select a payment method',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }
    if (emailController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your email',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (selectedMethod.value == 'KHQR') {
      _showKHQRDialog(context);
    } else if (selectedMethod.value == 'Card') {
      _showCardDialog(context);
    }
  }

  Future<void> _saveMembership() async {
    if (membershipType != null && price != null) {
      await MemberDB.insertMembership({
        'type': membershipType!,
        'price': price!,
        'purchasedAt': DateTime.now().toIso8601String(),
      });
    }
  }

  Future<void> _showPaymentSuccessDialog() async {
    await _saveMembership();
    final membershipController = Get.find<MembershipController>();
    membershipController.markPurchased(membershipType!);

    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Payment Successful',
          style: TextStyle(
            color: Colors.greenAccent,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        content: const Text(
          'Your payment has been completed successfully.\nEnjoy your membership!',
          style: TextStyle(color: Colors.white70),
          textAlign: TextAlign.center,
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Get.offAll(() => BottomMenu()),
              child: const Text(
                'OK',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showKHQRDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Scan KHQR to Pay',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '\$ $price',
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Icon(
              Icons.qr_code_2_rounded,
              size: 150,
              color: Colors.white70,
            ),
            const SizedBox(height: 15),
            const Text(
              'Use your banking app to scan this QR code.',
              style: TextStyle(color: Colors.white70, fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Close',
              style: TextStyle(color: Colors.greenAccent),
            ),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              _showPaymentSuccessDialog();
            },
            child: const Text(
              'Done',
              style: TextStyle(color: Colors.greenAccent),
            ),
          ),
        ],
      ),
    );
  }

  void _showCardDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Enter Card Details',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: cardNumberController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Card Number',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: expiryController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Expiry Date',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: cvvController,
              style: const TextStyle(color: Colors.white),
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'CVV',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              _showPaymentSuccessDialog();
            },
            child: const Text(
              'Pay Now',
              style: TextStyle(color: Colors.greenAccent),
            ),
          ),
        ],
      ),
    );
  }
}
