import 'package:flutter/material.dart';

class NotificationDemo extends StatelessWidget {
  const NotificationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notification Demo")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("🎬 New Movie Alert: The Khmer Legend is now showing!"),
                backgroundColor: Colors.redAccent,
                duration: Duration(seconds: 3),
              ),
            );
          },
          child: const Text("Show Notification"),
        ),
      ),
    );
  }
}