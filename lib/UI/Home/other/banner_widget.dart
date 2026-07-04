import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:myapp/Controller/banne_controller.dart';
import 'package:myapp/UI/Home/Details_page.dart';

class BannerWidget extends StatelessWidget {
  final BannerController controller = Get.put(BannerController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: controller.imageUrls.isEmpty
              ? Colors.grey
              : Colors.transparent,
        ),
        child: controller.imageUrls.isEmpty
            ? Center(child: Text('No banners available'))
            : CarouselSlider(
                items: controller.imageUrls.asMap().entries.map((entry) {
                  final index = entry.key;
                  final url = entry.value;
                  final movie = controller.movies.length > index
                      ? controller.movies[index]
                      : null;

                  return InkWell(
                    onTap: () {
                      if (movie != null) {
                        Get.to(
                          Detailspage(
                            title: movie.title,
                            description: movie.description,
                            posterUrl: movie.posterUrl,
                            actors: movie.actors,
                            director: movie.director,
                            release: movie.release,
                            rate: movie.rate,
                            trailer: movie.trailer,
                            time: movie.time,
                            type: movie.type,
                            plans: movie.plans,
                          ),
                        );
                      }
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        url,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return Center(child: CircularProgressIndicator());
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.error),
                      ),
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 450,
                  viewportFraction: 0.8,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  autoPlayInterval: Duration(seconds: 5),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                ),
              ),
      );
    });
  }
}
