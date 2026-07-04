// payment_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Ticket_controller.dart';
import 'package:myapp/UI/Home/Bottom_menu.dart';

class PaymentController extends GetxController {
  var selectedMethod = ''.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  final TicketController ticketController = Get.find<TicketController>();

  void setPaymentMethod(String method) => selectedMethod.value = method;

  void makePayment(BuildContext context, String price) {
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
    if (ticketController.selectedSeats.isEmpty) {
      Get.snackbar(
        'Error',
        'Please select at least one seat',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    if (selectedMethod.value == 'KHQR') {
      _showKHQRDialog(context, price);
    } else if (selectedMethod.value == 'Card') {
      _showCardDialog(context, price);
    }
  }

  void _showKHQRDialog(BuildContext context, String price) {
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
            Image.asset(
              'asset/Image/khqr.png',
              height: 180,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.qr_code_2_rounded,
                size: 150,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Use your banking app to scan this KHQR code.\nPayment will be verified automatically.',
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
            onPressed: () async {
              Get.back();
              await _showPaymentSuccessDialog();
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

  void _showCardDialog(BuildContext context, String price) {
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
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Card Number',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: expiryController,
              keyboardType: TextInputType.datetime,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Expiry Date (MM/YY)',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: cvvController,
              keyboardType: TextInputType.number,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'CVV',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              Get.back();
              await _showPaymentSuccessDialog();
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

  Future<void> _showPaymentSuccessDialog() async {
  final bookedSeats = await ticketController.confirmBooking();
  print('Seats saved: $bookedSeats');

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
        'Your payment has been completed successfully.\nYour seats are now reserved.',
        style: TextStyle(color: Colors.white70),
        textAlign: TextAlign.center,
      ),
      actions: [
        Center(
          child: TextButton(
            onPressed: () => Get.offAll(BottomMenu()),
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

}
