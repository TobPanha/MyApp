import 'package:flutter/material.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: Colors.redAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Welcome to CineStream!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Text(
                'By using our app, you agree to the following terms and conditions. Please read them carefully.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 24),
              Text(
                '1. Content Usage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'All movies, trailers, and images are for personal viewing only. Redistribution or commercial use is prohibited.',
              ),
              SizedBox(height: 16),
              Text(
                '2. Ticket Booking',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'Tickets booked through the app are non-refundable unless stated otherwise. Please verify showtimes and locations before booking.',
              ),
              SizedBox(height: 16),
              Text(
                '3. Privacy Policy',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'We collect minimal user data to improve your experience. Your data will never be sold or shared without consent.',
              ),
              SizedBox(height: 16),
              Text(
                '4. User Conduct',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'Users must refrain from posting offensive content in reviews or comments. Violations may result in account suspension.',
              ),
              SizedBox(height: 24),
              Text(
                'Thank you for using CineStream. Enjoy your movies!',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}