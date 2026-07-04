import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:myapp/model/fire_model.dart';

class BannerController extends GetxController {
  var imageUrls = <String>[].obs;
  var movies = <Movie>[].obs; 

  @override
  void onInit() {
    super.onInit();
    fetchBannerImages();
  }

  void fetchBannerImages() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('Movies')
          .limit(5)
          .get();

      final urls = querySnapshot.docs
          .map((doc) => doc['posterUrl'] as String)
          .toList();

      final movieList = querySnapshot.docs
          .map((doc) => Movie.fromFirestore(doc))
          .toList();

      movies.assignAll(movieList); 
      imageUrls.assignAll(urls);
    } catch (e) {
      print('Error fetching banner images: $e');
    }
  }
}