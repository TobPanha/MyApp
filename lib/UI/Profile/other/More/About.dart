import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "About App",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF121212),
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Logo
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('asset/logo/logo.png'),
                backgroundColor: Colors.grey[800],
              ),
            ),
            SizedBox(height: 16),
            // App Name
            Center(
              child: Text(
                "🎥 MovieMate",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.cyan,
                  shadows: [
                    Shadow(
                      color: Colors.black54,
                      offset: Offset(1, 1),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            // About Description Card
            Card(
              color: Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "MovieMate is your gateway to the world of cinema. Discover trending movies, explore genres, and enjoy a personalized experience tailored for Khmer and global audiences.",
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      height: 1.5,
                      letterSpacing: 0.2),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            SizedBox(height: 24),
            // Developer Section
            Card(
              color: Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "👨‍💻 Developer",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.cyan,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Tola — Junior Frontend Developer passionate about culturally relevant design and dynamic UI experiences.",
                      style: TextStyle(
                          fontSize: 16, color: Colors.white70, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            // Contact Section
            Card(
              color: Color(0xFF1E1E1E),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "📬 Contact",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.cyan,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Email: support@moviemate.app\nFacebook: fb.com/moviematekh",
                      style: TextStyle(
                          fontSize: 16, color: Colors.white70, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            // Footer Note
            Center(
              child: Text(
                "© 2025 MovieMate. All rights reserved.",
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
