import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Profile/other/Account/pay_controller.dart';

class PaymentMember extends StatelessWidget {
  final String price;
  const PaymentMember({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    final Paycontroller controller = Get.put(Paycontroller());

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('💳 Payment', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1F1F1F),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Choose Payment Method', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Obx(() => GestureDetector(
              onTap: () => controller.setPaymentMethod('KHQR'),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: controller.selectedMethod.value == 'KHQR' ? Colors.greenAccent.withOpacity(0.2) : Colors.grey[900],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: controller.selectedMethod.value == 'KHQR' ? Colors.greenAccent : Colors.white24)
                ),
                child: Row(
                  children: const [
                    Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 40),
                    SizedBox(width: 15),
                    Text('KHQR (QR Payment)', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 15),
            Obx(() => GestureDetector(
              onTap: () => controller.setPaymentMethod('Card'),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: controller.selectedMethod.value == 'Card' ? Colors.greenAccent.withOpacity(0.2) : Colors.grey[900],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: controller.selectedMethod.value == 'Card' ? Colors.greenAccent : Colors.white24)
                ),
                child: Row(
                  children: const [
                    Icon(Icons.credit_card, color: Colors.white, size: 40),
                    SizedBox(width: 15),
                    Text('Credit / Debit Card', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 25),
            const Text('Email Address', style: TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 8),
            TextField(controller: controller.emailController, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Enter your email', hintStyle: const TextStyle(color: Colors.white38), filled: true, fillColor: Colors.grey[900], border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.white24)))),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () => controller.makePayment(context),
                child: const Text('Pay Now', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
