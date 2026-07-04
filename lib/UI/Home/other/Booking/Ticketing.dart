import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Ticket_controller.dart';
import 'package:myapp/UI/Home/other/Booking/snack_with_booking.dart';

// ignore: must_be_immutable
class TicketBookingScreen extends StatelessWidget {
  final String timeSlots;
  final String title;
  final String image;
  TicketBookingScreen({
    super.key,
    required this.timeSlots,
    required this.title,
    required this.image,
  }) {
    controller.selectedTime.value = timeSlots;
  }

  final TicketController controller = Get.put(TicketController());
  var qty = 0.obs;
  var select = [].obs;
  var price = 4.5.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        title: Text('Book Movie Ticket', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF1F1F1F),
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Time Slot Info
            Text(
              'Selected Time Slot:',
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            SizedBox(height: 8),
            Obx(() {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  controller.selectedTime.isEmpty
                      ? 'Please select a time'
                      : controller.selectedTime.value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: controller.selectedTime.isEmpty
                        ? Colors.red
                        : Colors.blueAccent,
                  ),
                ),
              );
            }),
            SizedBox(height: 20),

            // Screen Indicator
            Center(
              child: Container(
                height: 20,
                width: MediaQuery.of(context).size.width * 0.6,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.redAccent, Colors.red],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 8),
            Center(
              child: Text(
                'SCREEN',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
            ),
            SizedBox(height: 20),

            // Seat Grid
            Expanded(
              child: GridView.builder(
                itemCount: controller.seats.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 8,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final seat = controller.seats[index];

                  return Obx(() {
                    final isSelected = controller.selectedSeats.contains(seat);
                    final isBooked = controller.bookedSeats.contains(seat);
                    return GestureDetector(
                      onTap: isBooked
                          ? null
                          : () => controller.toggleSeat(seat),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isBooked
                              ? Colors.black
                              : isSelected
                              ? Colors.greenAccent
                              : Colors.white24,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.event_seat),
                            Text(
                              seat,
                              style: TextStyle(
                                color: isBooked ? Colors.white70 : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              ),
            ),

            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Icon(Icons.event_seat, size: 50, color: Colors.white),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Text(
                          'Price per Seat: ',
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          '\$${price.value.toStringAsFixed(2)}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  children: [
                    SizedBox(height: 5),
                    Text(
                      'Total Seats Selected',
                      style: TextStyle(color: Colors.white70),
                    ),
                    Obx(
                      () => Text(
                        '${controller.selectedSeats.length}',
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.local_activity, size: 50, color: Colors.white),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                        Obx(() {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '\$ ${controller.selectedSeats.length * price.value}',
                                style: TextStyle(
                                  color: Colors.greenAccent,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return Obx(
                                        () => AlertDialog(
                                          backgroundColor: Color(0xFF1F1F1F),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          title: Row(
                                            children: [
                                              Icon(
                                                Icons.event_seat,
                                                color: Colors.greenAccent,
                                              ),
                                              SizedBox(width: 10),
                                              Text(
                                                'Selected Seats',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          content: Container(
                                            width: double.maxFinite,
                                            child:
                                                controller.selectedSeats.isEmpty
                                                ? Center(
                                                    child: Text(
                                                      'No seats selected',
                                                      style: TextStyle(
                                                        color: Colors.redAccent,
                                                      ),
                                                    ),
                                                  )
                                                : SingleChildScrollView(
                                                    child: Wrap(
                                                      spacing: 8,
                                                      runSpacing: 8,
                                                      children: controller
                                                          .selectedSeats
                                                          .map(
                                                            (seat) => Container(
                                                              padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        12,
                                                                    vertical: 8,
                                                                  ),
                                                              decoration: BoxDecoration(
                                                                color: Colors
                                                                    .greenAccent
                                                                    .withOpacity(
                                                                      0.8,
                                                                    ),
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      12,
                                                                    ),
                                                              ),
                                                              child: Text(
                                                                seat,
                                                                style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                              ),
                                                            ),
                                                          )
                                                          .toList(),
                                                    ),
                                                  ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: Text(
                                                'Close',
                                                style: TextStyle(
                                                  color: Colors.greenAccent,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                icon: Icon(
                                  Icons.arrow_drop_down,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ],
                ),
                // Confirm Button
                Obx(
                  () => Container(
                    width: 150,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            controller.selectedTime.isEmpty ||
                                controller.selectedSeats.isEmpty
                            ? Colors.grey
                            : Colors.greenAccent,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed:
                          controller.selectedTime.isEmpty ||
                              controller.selectedSeats.isEmpty
                          ? null
                          : () {
                              final selectedSeatString = controller
                                  .selectedSeats
                                  .join(',');

                              Get.to(
                                SnackWithBooking(
                                  title: title,
                                  poster: image,
                                  time: timeSlots,
                                  seat: selectedSeatString,
                                  totalSeats: controller.selectedSeats.length
                                      .toString(),
                                ),
                              );
                            },

                      child: Text(
                        'Confirm Booking',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
