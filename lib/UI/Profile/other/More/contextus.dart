import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Contact Us", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF121212),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionHeader("General Info"),
            contactCard(Icons.phone, "0123456789", onTap: () => launchUrl(Uri.parse("tel:0123456789"))),
            contactCard(Icons.mail, "Messenger", onTap: () {/* open messenger */}),
            contactCard(Icons.alternate_email_outlined, "info@1212.com.kh", onTap: () => launchUrl(Uri.parse("mailto:info@1212.com.kh"))),

            SizedBox(height: 30),
            sectionHeader("Sales Info"),
            contactCard(Icons.phone, "0987654321", onTap: () => launchUrl(Uri.parse("tel:0987654321"))),
            contactCard(Icons.alternate_email_outlined, "sales@1212.com.kh", onTap: () => launchUrl(Uri.parse("mailto:sales@1212.com.kh"))),
          ],
        ),
      ),
    );
  }

  Widget sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white70,
        ),
      ),
    );
  }

  Widget contactCard(IconData icon, String title, {VoidCallback? onTap}) {
    return Card(
      color: Color(0xFF1F1F1F),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Colors.cyanAccent,
          child: Icon(icon, color: Colors.black),
        ),
        title: Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
      ),
    );
  }
}
