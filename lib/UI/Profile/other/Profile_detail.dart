import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Rename_controller.dart';

class ProfileDetailPage extends StatelessWidget {
  ProfileDetailPage({super.key});

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final cpasswordController = TextEditingController();
  final profileController = Get.put(Renamecontroller());
  

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        centerTitle: true,
        title: Text("Profile Details", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF121212),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('User')
            .doc(user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data?.data() == null) {
            return const Center(
              child: Text(
                "No profile data found",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final userData = snapshot.data!.data() as Map<String, dynamic>;
          final name = userData['user_name'] ?? "No Name";
          final email = userData['user_email'] ?? "No Email";
          final image = userData['user_img'] ?? "";

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: image.isNotEmpty
                        ? NetworkImage(image)
                        : null,
                    backgroundColor: Colors.grey[800],
                    child: image.isEmpty
                        ? Icon(Icons.person, size: 50, color: Colors.white70)
                        : null,
                  ),
                  SizedBox(height: 16),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    email,
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  SizedBox(height: 24),
                  textf(
                    myHintText: 'Username',
                    myController: usernameController,
                    myicon: Icons.person,
                  ),
                  SizedBox(height: 16),
                  Obx(
                    () => ElevatedButton(
                      onPressed: profileController.isLoading.value
                          ? null
                          : () {
                              final newName = usernameController.text.trim();
                              final password = passwordController.text.trim();
                              final cpassword = cpasswordController.text.trim();
                              profileController.renameUser(
                                newName,
                                password,
                                cpassword
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  Colors.lightBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        minimumSize: Size(350, 60),
                      ),
                      child: Text(
                        profileController.isLoading.value
                            ? 'loading...'
                            : 'Rename',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

Widget textf({
  required String myHintText,
  required TextEditingController myController,
  required IconData myicon,
}) {
  return TextField(
    controller: myController,
    style: TextStyle(color: Colors.white),
    decoration: InputDecoration(
      hintText: myHintText,
      hintStyle: TextStyle(color: Colors.grey),
      prefixIcon: Icon(myicon),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey, width: 1.5),
      ),

      // Border when the TextField is focused
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue, width: 2.0),
      ),
    ),
  );
}
