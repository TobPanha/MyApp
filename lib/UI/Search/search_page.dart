import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/search_controller.dart';
import 'package:myapp/UI/Home/Details_page.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});

  final searchController = Get.put(SearchControllers());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Color(0xFF121212),
        title: TextField(
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Search...',
            hintStyle: TextStyle(color: Colors.grey),
            filled: true,
            fillColor: Colors.black26,
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            prefixIcon: Icon(Icons.search, color: Colors.white),
          ),
          onChanged: (value) {
            searchController.searchMovies(value);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Obx(() {
            if (searchController.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }

            if (searchController.searchResults.isEmpty) {
              return Center(
                child: Text(
                  "No results found",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: searchController.searchResults.length,
              itemBuilder: (context, index) {
                final product = searchController.searchResults[index];
                return InkWell(
                  onTap: () {
                    Get.to(
                      Detailspage(
                        title: '${product['title']}',
                        description: '${product['des']}',
                        posterUrl: "${product['posterUrl']}",
                        actors: '${product['Actors']}',
                        director: '${product['Director']}',
                        release: '${product['Release']}',
                        rate: '${product['rating']}',
                        trailer: '${product['trailerUrl']}',
                        time: '${product['Duration']}',
                        type: '${product['categories']}',
                        plans: '${product['Plans']}',
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Stack(
                          children: [
                            Container(
                              width: 120,
                              height: 170,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    "${product['posterUrl']}",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                            ),
                            Positioned(
                              left: 12,
                              top: 5,
                              child: Container(
                                width: 70,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.black45,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    '⭐ ${product['rating']}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: Colors.white,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['title'].length > 25
                                  ? product['title'].substring(0, 23) + '...'
                                  : product['title'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),

                            Text(
                              '📅 ${product['Release']}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Colors.white38,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              '⏲️ ${product['Duration']} Minutes',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Colors.white38,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              '🎬 ${product['categories']} | Movie',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Colors.white38,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 10),
                            Container(
                              width: 70,
                              height: 30,
                              decoration: BoxDecoration(
                                color: product['Plans'] == 'Free'
                                    ? Colors.blue
                                    : Colors.orange,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  '${product['Plans']}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
