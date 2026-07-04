import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Login%20Form/welcome.dart';
import 'package:myapp/UI/Profile/Account.dart';
import 'package:myapp/UI/Profile/General.dart';
import 'package:myapp/UI/Profile/More.dart';
import 'package:myapp/UI/Profile/other/Profile_detail.dart';
import 'package:myapp/UI/Profile/profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Setting',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        backgroundColor: Color(0xFF121212),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => Get.to(ProfileDetailPage()),
                  child: HeaderProfile(),
                ),
                SizedBox(height: 15),
                Text(
                  "  Other settings",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                SizedBox(height: 15),
                BodyProfile(),
                SizedBox(height: 15),
                const FooterProfile(),
                SizedBox(height: 15),
                Morepage(),
                SizedBox(height: 15),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Get.defaultDialog(
                        title: "Confirmation",
                        titleStyle: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.redAccent,
                        ),
                        middleText: "Do you want to exit here?",
                        middleTextStyle: const TextStyle(
                          fontSize: 18,
                          color: Colors.white70,
                        ),
                        backgroundColor: const Color(0xFF1E1E1E),
                        radius: 10,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        textCancel: "No",
                        cancelTextColor: Colors.white,
                        textConfirm: "Yes",
                        confirmTextColor: Colors.white,
                        buttonColor: Colors.blueAccent,
                        onCancel: () {
                          Get.back();
                        },
                        onConfirm: () {
                          Get.to(() => Welcome());
                        },
                      );
                    },
                    // ignore: sort_child_properties_last
                    child: Text(
                      "Log out",
                      style: TextStyle(color: Colors.blue, fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87, // Dark background
                      side: BorderSide(
                        color: Colors.lightBlueAccent,
                        width: 2,
                      ), // Blue outline
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 100,
                        vertical: 16,
                      ),
                      elevation: 4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
