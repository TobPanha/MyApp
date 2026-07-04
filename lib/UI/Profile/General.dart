import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Profile/other/General/Language.dart';
import 'package:myapp/UI/Profile/other/General/Notification.dart';
import 'package:myapp/UI/Profile/other/General/clear.dart';

class FooterProfile extends StatelessWidget {
  const FooterProfile({super.key});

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
            Text('General',style: TextStyle(fontSize: 25, color: Colors.white),),
            buildMenuItem(Icons.notifications,'Notification',NotificationPage()),
            Divider(color: Colors.white24),
            buildMenuItem(Icons.language, 'Language', Language()),
            Divider(color: Colors.white24),
            buildMenuItem(Icons.delete, 'Clear Cache', ClearCachePage()),
            Divider(color: Colors.white24),
          ],
        ),
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String title, Widget type, ) {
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
