import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Ticket_controller.dart';
import 'package:myapp/UI/Home/other/Booking/Ticketing.dart';

class Timebooking extends StatelessWidget {
  final String image;
  final String title;
  const Timebooking({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          timeSlots(image, '10:00 AM', title),
          const SizedBox(height: 16),
          timeSlots(image, '1:00 PM', title),
          const SizedBox(height: 16),
          timeSlots(image, '4:00 PM', title),
        ],
      ),
    );
  }
}

Widget timeSlots(String image, String time, String title) {
  return Container(
    height: 200,
    width: double.infinity,
    child: Stack(
      children: [
        // Background image
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            image,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),

        // Blur effect with overlay
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '2D',
                    style: TextStyle(
                      fontSize: 35,
                      color: Colors.blue[700],
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(
                        Icons.volume_up_rounded,
                        size: 30,
                        color: Colors.white,
                      ),
                      Text(
                        '  ENG',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '  |  ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'PREMIUM HALL',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Colors.amber[800],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.85),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () async {
  TicketController controller = Get.put(TicketController());
  await controller.loadBookedSeats(title, time); // <--- important
  Get.to(
    TicketBookingScreen(
      timeSlots: time,
      title: title,
      image: image,
    ),
  );
},

                    child: Text(time),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
