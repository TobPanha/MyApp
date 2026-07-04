import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/UI/Home/Details_page.dart';
import 'package:myapp/UI/Home/other/See_all_page.dart';

class GridviewWidget extends StatelessWidget {
  final String categories;
  const GridviewWidget({super.key, required this.categories});

  Stream<QuerySnapshot> getMovieStream() {
    if (categories == 'All') {
      return FirebaseFirestore.instance.collection('Movies').snapshots();
    } else {
      return FirebaseFirestore.instance
          .collection('Movies')
          .where('categories', isEqualTo: categories)
          .snapshots();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      width: double.infinity,
      child: StreamBuilder(
        stream: getMovieStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text(
                'No movies found',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.docs.length > 9
                ? 10
                : snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              if (snapshot.data!.docs.length > 9 && index == 9) {
                return InkWell(
                  onTap: () {
                    Get.to(SeeAllPage());
                  },
                  child: Container(
                    width: 150,
                    height: 250,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        'See More',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }

              final product =
                  snapshot.data!.docs[index].data() as Map<String, dynamic>;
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
                child: Stack(
                  children: [
                    Container(
                      width: 150,
                      height: 250,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: NetworkImage("${product['posterUrl']}"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Text(
                        '${product['title']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              blurRadius: 4,
                              color: Colors.black,
                              offset: Offset(1, 1),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
