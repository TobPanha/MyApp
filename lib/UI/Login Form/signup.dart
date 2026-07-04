import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Login%20Form/terms&service.dart';
import 'package:myapp/UI/Profile/other/More/Privacy_Policy.dart';
import 'package:myapp/model/auth.dart';

// ignore: must_be_immutable
class Signup extends StatelessWidget {
  Signup({super.key});

  final SignupController controller = Get.put(SignupController());
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  authController auth = Get.put(authController());
  final bool checkbok = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        centerTitle: true,
        title: Text(
          'Sign Up',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF121212),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Center(
                child: Text(
                  "Let's get started",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 30,
                    color: Colors.white,
                  ),
                ),
              ),
              Center(
                child: Text(
                  'The latest movies and series are here',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
              ),
              SizedBox(height: 20),
              textf(
                myHintText: "Full Name",
                myController: usernameController,
                myicon: Icons.person,
              ),
              SizedBox(height: 20),
              textf(
                myHintText: "Email Address",
                myController: emailController,
                myicon: Icons.email,
              ),
              SizedBox(height: 20),
              textf(
                myHintText: "Password",
                myController: passwordController,
                myicon: Icons.lock,
              ),
              SizedBox(height: 20),
              Obx(
                () => CheckboxListTile(
                  title: RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.black, fontSize: 16),
                      children: [
                        TextSpan(text: "I agree to the ",style: TextStyle(
                          color: Colors.white
                        )),
                        TextSpan(
                          text: "Terms and Services",
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.to(TermsAndConditionsPage());
                              // You can also navigate to a Terms page here
                            },
                        ),
                        TextSpan(text: " & "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.to(PrivacyPolicy());
                              // You can also navigate to a Privacy page here
                            },
                        ),
                      ],
                    ),
                  ),
                  value: controller.isAgreed.value,
                  onChanged: (value) =>
                      controller.isAgreed.value = value ?? false,
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: Colors.white,
                  checkColor: Colors.black,
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: Obx(
                  () => ElevatedButton.icon(
                    onPressed: auth.isloading.value
                        ? null
                        : () {
                            if (controller.isAgreed.value == true) {
                              auth.signup(
                                emailController.text.trim(),
                                passwordController.text.trim(),
                                usernameController.text.trim(),
                              );
                            } else {
                              Get.snackbar('Signup', 'Please try again!!');
                            }
                            usernameController.clear();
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
                        : const Icon(Icons.person_add, size: 28),
                    label: Text(
                      auth.isloading.value ? "Signing Up..." : "Sign Up",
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

class SignupController extends GetxController {
  var isAgreed = false.obs;
}
