import 'package:flutter/material.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF121212),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Movie & Cinimax! Your privacy is important to us. This Privacy Policy explains how we collect, use, and protect your information when you use our app.',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 20),

            const Text(
              'Information We Collect',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            const Text('''
We may collect the following types of data:
- Personal Info: Name, email, and profile picture (if you sign in)
- Device Info: Device type, OS version, and language settings
- Usage Data: Movies watched, favorites, and search history
- Location (Optional): To show nearby cinemas or local content
''', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 20),

            const Text(
              'How We Use Your Data',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            const Text('''
We use your data to:
- Personalize movie recommendations
- Improve app performance and fix bugs
- Send notifications about new releases (if enabled)
- Show relevant ads (if applicable)
''', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 20),

            const Text(
              'Data Security',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            const Text('''
We use industry-standard encryption and secure servers to protect your data. We do not sell your personal information to third parties.
''', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 20),

            const Text(
              'Third-Party Services',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            const Text('''
Our app may use third-party services such as:
- Firebase (for analytics and crash reporting)
- AdMob (for displaying ads)
- YouTube API (for showing trailers)

These services may collect data according to their own privacy policies.
''', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 20),

            const Text(
              'Your Choices',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            const Text('''
You have control over your data:
- You can turn off location access in your device settings
- You can opt out of notifications in the app settings
- You can request data deletion by contacting us
''', style: TextStyle(fontSize: 16, color: Colors.white70)),
            const SizedBox(height: 20),

            const Text(
              'Contact Us',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            const Text('''
If you have any questions or concerns about this Privacy Policy, please contact us at:

📧 support@cinimaxapp.fake
''', style: TextStyle(fontSize: 16, color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
