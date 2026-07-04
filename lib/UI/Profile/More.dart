import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Profile/other/More/About.dart';
import 'package:myapp/UI/Profile/other/More/Helpfaq.dart';
import 'package:myapp/UI/Profile/other/More/Privacy_Policy.dart';
import 'package:myapp/UI/Profile/other/More/contextus.dart';

class Morepage extends StatelessWidget {
  const Morepage({super.key});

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
            Text('More',style: TextStyle(fontSize: 25, color: Colors.white),),
            buildMenuItem(Icons.shield,'Legal and Policies', PrivacyPolicy()),
            Divider(color: Colors.white24),
            buildMenuItem(Icons.note, 'About Us', AboutPage()),
            Divider(color: Colors.white24),
            buildMenuItem(Icons.question_mark, 'Help & Feedback',HelpFaqPage()),
            Divider(color: Colors.white24),
            buildMenuItem(Icons.help, 'Context Us', ContactUs()),
            Divider(color: Colors.white24),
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
