import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/model/auth.dart';
import 'package:myapp/UI/Login%20Form/forgot_password.dart';

// ignore: must_be_immutable
class Login extends StatelessWidget {
  Login({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  authController auth = Get.put(authController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Color(0xFF121212),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        centerTitle: true,
        title: Text(
          'Loign',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Center(
              child: Text(
                "Hi 👋",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 30,
                  color: Colors.white,
                ),
              ),
            ),
            Container(
              width: 300,
              child: Text(
                'Welcome back! Please enter your details.',
                style: TextStyle(fontSize: 18, color: Colors.white70),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 25),
            textf(
              myHintText: "Email Address",
              myController: emailController,
              myicon: Icons.email,
            ),
            SizedBox(height: 25),
            textf(
              myHintText: "Password",
              myController: passwordController,
              myicon: Icons.lock,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Get.to(ForgotPassword());
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(color: Colors.lightBlueAccent),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Center(
              child: Obx(
                () => ElevatedButton.icon(
                  onPressed: auth.isloading.value
                      ? null
                      : () {
                          auth.signIn(
                            emailController.text,
                            passwordController.text,
                          );
                          emailController.clear();
                          passwordController.clear();
                        },
                  icon: auth.isloading.value
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : const Icon(Icons.person, size: 28),
                  label: Text(
                    auth.isloading.value ? "Login..." : "Login",
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 2,
                    minimumSize: Size(350, 60),
                  ),
                ),
              ),
            ),
          ],
        ),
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
