import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Profile/other/Account/Member.dart';
import 'package:myapp/UI/Profile/other/Account/reset_password.dart';
import 'package:myapp/UI/Profile/other/Account/download_page.dart';

class BodyProfile extends StatelessWidget {
  const BodyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.grey[850],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Account',
              style: TextStyle(fontSize: 25, color: Colors.white),
            ),
            InkWell(
              child: buildMenuItem(Icons.person, 'Member', MembershipPage()),
            ),
            Divider(color: Colors.white24),
            InkWell(
              child: buildMenuItem(
                Icons.lock,
                'Change Password',
                ResetPasswordPage(),
              ),
            ),
            Divider(color: Colors.white24),
            InkWell(
              child: buildMenuItem(Icons.download_sharp, 'Download', DownloadPage()),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String title, Widget type) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: TextStyle(color: Colors.white)),
      trailing: Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 18),
      onTap: () {
        Get.to(type);
      },
    );
  }
}
