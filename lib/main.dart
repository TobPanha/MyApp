import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:myapp/Controller/Snack_controller .dart';
import 'package:myapp/Controller/Ticket_controller.dart';


import 'UI/Login Form/welcome.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 2. Initialize Google Sign-In Client ID explicitly for Web platform
  if (kIsWeb) {
    GoogleSignIn(
      clientId: "39240812401-71m9tg6s9gqijldf6142ommra41p5u34.apps.googleusercontent.com",
      scopes: ['email', 'profile'],
    );
  }

  // 3. Dependency Injection
  Get.put(TicketController(), permanent: true);
  Get.put(SnackController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "CINEMAX",
      home: Welcome(), 
    );
  }
}