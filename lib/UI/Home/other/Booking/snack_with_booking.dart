import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Snack_controller%20.dart';
import 'package:myapp/UI/Home/other/Booking/reportMoive.dart';
import 'package:myapp/UI/Home/other/Booking/reportbooking_with_parameter.dart';

class SnackWithBooking extends StatelessWidget {
  final String title;
  final String time;
  final String poster;
  final String seat;
  final String totalSeats;
  SnackWithBooking({
    super.key,
    required this.title,
    required this.poster,
    required this.time,
    required this.seat,
    required this.totalSeats,
  });

  final SnackController controller = Get.put(SnackController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            controller.clearQty();
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        title: const Text(
          'Snacks',
          style: TextStyle(fontSize: 25, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF121212),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(color: Colors.black.withOpacity(0.5)),
              ),
            ),
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Obx(
                () => Column(
                  children: [
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 1,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 3,
                            ),
                        itemCount: controller.snackList.length,
                        itemBuilder: (context, index) {
                          final snack = controller.snackList[index];

                          // Initialize quantity if not exists
                          controller.snackQty.putIfAbsent(
                            snack.name,
                            () => 0.obs,
                          );

                          return ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Stack(
                              children: [
                                BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 12,
                                    sigmaY: 12,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 140,
                                        width: 120,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          image: DecorationImage(
                                            image: AssetImage(snack.image),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          snack.name,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          '\$${snack.price.toStringAsFixed(2)}',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.red[700],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Spacer(),

                                    // 🔹 Add/Remove Buttons
                                    Obx(() {
                                      final count =
                                          controller
                                              .snackQty[snack.name]
                                              ?.value ??
                                          0;
                                      return Row(
                                        children: [
                                          if (count > 0)
                                            InkWell(
                                              onTap: () =>
                                                  controller.decreaseQty(snack),
                                              child: const CircleAvatar(
                                                backgroundColor: Colors.black,
                                                child: Icon(
                                                  Icons.remove,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          const SizedBox(width: 8),
                                          if (count > 0)
                                            Text(
                                              count.toString(),
                                              style: const TextStyle(
                                                fontSize: 18,
                                                color: Colors.white,
                                              ),
                                            ),
                                          const SizedBox(width: 8),
                                          InkWell(
                                            onTap: () =>
                                                controller.increaseQty(snack),
                                            child: const CircleAvatar(
                                              backgroundColor: Colors.black,
                                              child: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                                    const SizedBox(width: 20),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                color: Colors.red[900],
                height: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const SizedBox(width: 10),
                        Icon(Icons.price_check, size: 40, color: Colors.white),
                        const SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(color: Colors.white),
                            ),
                            Obx(
                              () => Text(
                                '\$${controller.totalPrice.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // IconButton(
                        //   onPressed: () {},
                        //   icon: const Icon(
                        //     Icons.arrow_drop_down_sharp,
                        //     size: 40,
                        //     color: Colors.white,
                        //   ),
                        // ),
                      ],
                    ),
                    Obx(() {
                      final count = controller.totalQty;
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                          ),
                          onPressed: () {
                            double moviePrice = 4.5;
                            double totalMoviePrice =
                                moviePrice *
                                seat.split(',').length; // movie seats total

                            if (count > 0) {
                              Get.to(
                                ReportbookingWithParameter(
                                  title: title,
                                  time: time,
                                  poster: poster,
                                  seat: seat,
                                  totalSeats: totalSeats,
                                  totalPriceMovie: totalMoviePrice.toString(),
                                ),
                              );
                            } else {
                              Get.to(
                                Reportmoive(
                                  title: title,
                                  time: time,
                                  poster: poster,
                                  seat: seat,
                                  totalSeats: totalSeats,
                                  totalPriceMovie: totalMoviePrice.toString(),
                                ),
                              );
                            }
                          },
                          child: Text(
                            count > 0 ? 'Checkout' : 'Skip',
                            style: TextStyle(color: Colors.red[900]),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
