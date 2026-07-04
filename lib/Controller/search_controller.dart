import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class SearchControllers extends GetxController {
  var searchResults = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadAllMovies(); // ✅ load all movies when controller starts
  }

  Future<void> loadAllMovies() async {
    try {
      isLoading.value = true;

      var result = await FirebaseFirestore.instance
          .collection('Movies')
          .get();

      searchResults.value = result.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchMovies(String query) async {
    try {
      isLoading.value = true;

      var result = await FirebaseFirestore.instance
          .collection('Movies')
          .get();

      if (query.isEmpty) {
        // ✅ show all movies if no query
        searchResults.value = result.docs.map((doc) => doc.data()).toList();
      } else {
        // ✅ filter results (case-insensitive)
        searchResults.value = result.docs
            .map((doc) => doc.data())
            .where((movie) =>
                movie['title']
                    .toString()
                    .toLowerCase()
                    .contains(query.toLowerCase()))
            .toList();
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
