import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/favorite_controller.dart';
import 'package:myapp/UI/Home/Details_page.dart';

class FavoritePage extends StatelessWidget {
  final FavoriteController controller = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          'My Favorites',
          style: TextStyle(fontSize: 23, color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      body: Obx(() {
        if (controller.movies.isEmpty) {
          return const Center(
            child: Text(
              'No favorite movies yet.',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.movies.length,
          itemBuilder: (context, index) {
            final movie = controller.movies[index];

            return InkWell(
              onTap: () {
                Get.to(
                  Detailspage(
                    title: movie['title'],
                    description: movie['description'],
                    posterUrl: movie['posterUrl'],
                    rate: movie['rate'],
                    trailer: movie['trailer'],
                    actors: movie['actors'],
                    director: movie['director'],
                    release: movie['release'],
                    time: movie['time'],
                    type: movie['type'],
                    plans: movie['plans'],
                  ),
                );
              },

              child: Card(
                color: Colors.grey[900],
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 120,
                      height: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(movie['posterUrl']),
                          fit: BoxFit.cover,
                        ),
                      ),
                      margin: const EdgeInsets.all(8),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie['title'] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '⭐ ${movie['rate']}',
                              style: const TextStyle(
                                color: Colors.amber,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '🎬 ${movie['type']}',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    controller.deleteMovie(movie['id']);
                                    Get.snackbar(
                                      'Deleted',
                                      '${movie['title']} removed',
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.redAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('Delete'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
