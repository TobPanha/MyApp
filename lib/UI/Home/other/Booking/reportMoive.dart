import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Snack_controller%20.dart';
import 'package:myapp/UI/Home/other/Booking/payment.dart';

class Reportmoive extends StatelessWidget {
  final String title;
  final String time;
  final String poster;
  final String seat;
  final String totalSeats;
  final String totalPriceMovie;

  const Reportmoive({
    super.key,
    required this.title,
    required this.time,
    required this.poster,
    required this.seat,
    required this.totalSeats,
    required this.totalPriceMovie,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFF121212),
      appBar: AppBar(
        backgroundColor:  Color(0xFF121212),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon:  Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              'Reservation Details',
              style: TextStyle(fontSize: 22, color: Colors.white),
            ),
             SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color:  Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 10,
                    offset:  Offset(0, 4),
                  ),
                ],
              ),
              padding:  EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Movie Poster
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          poster,
                          width: 120,
                          height: 160,
                          fit: BoxFit.cover,
                        ),
                      ),
                       SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style:  TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                             SizedBox(height: 10),
                            Row(
                              children: [
                                 Icon(
                                  Icons.access_time,
                                  color: Colors.white70,
                                  size: 18,
                                ),
                                 SizedBox(width: 6),
                                Text(
                                  time,
                                  style:  TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                             SizedBox(height: 10),
                            Row(
                              children: [
                                 Icon(
                                  Icons.event_seat,
                                  color: Colors.white70,
                                  size: 18,
                                ),
                                 SizedBox(width: 6),
                                 Text(
                                  "Seats: ",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  seat,
                                  style:  TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                             SizedBox(height: 10),
                            Text(
                              "$totalSeats Tickets",
                              style:  TextStyle(
                                color: Colors.greenAccent,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                   Divider(color: Colors.white24, height: 40),

                  // Total Price Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                            "🎬 Movie Price",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "\$$totalPriceMovie",
                            style:  TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                       Divider(color: Colors.white24, height: 25),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           Text(
                            "🧾 Grand Total",
                            style: TextStyle(
                              color: Colors.greenAccent,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "\$${double.parse(totalPriceMovie).toStringAsFixed(2)}",
                            style:  TextStyle(
                              color: Colors.greenAccent,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                   SizedBox(height: 30),
                  Center(
                    child: ElevatedButton.icon(
                      icon:  Icon(
                        Icons.check_circle_outline,
                        color: Colors.black,
                      ),
                      label:  Text(
                        "Continue",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                        padding:  EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        SnackController controller = Get.put(SnackController());
                        controller.clearQty();
                        final totalBooking = double.parse(totalPriceMovie);
                        Get.to(PaymentScreen(price: totalBooking.toStringAsFixed(2)));
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
