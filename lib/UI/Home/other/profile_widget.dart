import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:myapp/UI/Favorite/faveritePage.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('User')
          .doc(user!.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const Center(child: Text("No user found",style: TextStyle(color: Colors.white),));
        }

        var userData = snapshot.data!.data() as Map<String, dynamic>;

        String name = userData['user_name'] ?? "No Name";
        String email = userData['user_email'] ?? "No Email";
        String image = userData['user_img'] ?? "";

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: image.isNotEmpty
                      ? NetworkImage(image)
                      : null,
                  child: image.isEmpty ? const Icon(Icons.person) : null,
                  radius: 25,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 20,
                      ),
                    ),
                    Text(email, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            CircleAvatar(
              backgroundColor: Colors.transparent,
              child: IconButton(
                onPressed: () {
                  Get.to(FavoritePage());
                },
                iconSize: 30,
                icon: const Icon(Icons.favorite, color: Colors.pink),
              ),
            ),
          ],
        );
      },
    );
  }
}
