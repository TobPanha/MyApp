import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Profile/other/Account/member_controller.dart';
import 'package:myapp/UI/Profile/other/Account/pay_controller.dart';
import 'package:myapp/UI/Profile/other/Account/payment_member.dart';

class MembershipPage extends StatelessWidget {
  MembershipPage({super.key});

  final Paycontroller paymentController = Get.put(Paycontroller());
  final MembershipController membershipController = Get.put(MembershipController());

  Widget membershipCard({required String type, required String price, required Color startColor, required Color endColor, required IconData icon}) {
    return Obx(() {
      bool purchased = membershipController.isPurchased(type);

      return Container(
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [startColor, endColor], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, size: 48, color: Colors.white),
              const SizedBox(width: 16),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(type, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(price, style: const TextStyle(color: Colors.white70, fontSize: 16)),
              ]),
              const Spacer(),
              ElevatedButton(
                onPressed: purchased
                    ? null
                    : () {
                        paymentController.membershipType = type;
                        paymentController.price = price;
                        Get.to(() => PaymentMember(price: price));
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: purchased ? Colors.greenAccent : Colors.orangeAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  purchased ? '$type Selected' : (type == 'Free' ? 'Select' : 'Buy'),
                  style: TextStyle(color: purchased ? Colors.black : Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Membership', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E1E1E),
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          membershipCard(type: 'Free', price: '0\$ / month', startColor: Colors.blueGrey, endColor: Colors.blueGrey.shade700, icon: Icons.card_membership),
          membershipCard(type: 'Premium', price: '5\$ / month', startColor: Colors.orange, endColor: Colors.deepOrange, icon: Icons.star),
        ],
      ),
    );
  }
}
