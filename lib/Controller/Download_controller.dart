
import 'package:dio/dio.dart' show Dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/DB/favoriteDB.dart';
import 'package:myapp/UI/Profile/other/Account/member_controller.dart';
import 'package:path_provider/path_provider.dart';

class Downloadcontroller extends GetxController {
  // Form fields (if you use them in a form somewhere)
  var title = ''.obs;
  var description = ''.obs;
  var posterUrl = ''.obs;
  var rate = ''.obs;
  var trailer = ''.obs;
  var actors = ''.obs;
  var director = ''.obs;
  var release = ''.obs;
  var time = ''.obs;
  var type = ''.obs;
  var plans = ''.obs;

  var downloads = <Map<String, dynamic>>[].obs;
  var downloadedItems = <String>{}.obs;
  var progressMap = <String, double>{}.obs;
  var downloadingMap = <String, bool>{}.obs;

  final membershipController = Get.put(MembershipController());

  Future<void> loadDownloads() async {
    downloads.value = await MovieDB.getMovies();
  }

  // ✅ Delete a downloaded movie by its ID
  Future<void> deleteDownload(int id) async {
    await MovieDB.deleteMovie(id);
    loadDownloads();
    Get.snackbar(
      'Deleted',
      'Movie removed from downloads',
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
    );
  }

  Future<void> saveMovie() async {
    await MovieDB.insertMovie({
      'title': title.value,
      'description': description.value,
      'posterUrl': posterUrl.value,
      'rate': rate.value,
      'trailer': trailer.value,
      'actors': actors.value,
      'director': director.value,
      'release': release.value,
      'time': time.value,
      'type': type.value,
      'plans': plans.value,
    });

    Get.snackbar(
      'Success',
      'Saved successfully',
      backgroundColor: Colors.greenAccent,
      colorText: Colors.black,
    );

    // Clear form fields after saving
    title.value = '';
    description.value = '';
    posterUrl.value = '';
    rate.value = '';
    trailer.value = '';
    actors.value = '';
    director.value = '';
    release.value = '';
    time.value = '';
    type.value = '';
    plans.value = '';

    loadDownloads(); // Refresh list
  }

  // ✅ Save a movie directly from a map (used when downloading)
  Future<void> saveMovieFromMap(Map<String, dynamic> item) async {
    // Make sure 'id' doesn’t exist to avoid UNIQUE constraint errors
    item.remove('id');

    await MovieDB.insertMovie(item);

    Get.snackbar(
      'Downloaded',
      '${item['title']} has been saved!',
      backgroundColor: Colors.greenAccent,
      colorText: Colors.black,
    );

    loadDownloads(); // Refresh after saving
  }

  // ✅ Download movie trailer or video using Dio
  Future<void> downloadFile(Map<String, dynamic> movie) async {
    final url = movie['trailer'] ?? '';
    final fileName = '${movie['title']}.mp4';
    final movieId = movie['title'] ?? '';

    if (url.isEmpty) {
      Get.snackbar(
        'Error',
        'No download URL found for this movie.',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    downloadingMap[movieId] = true;
    progressMap[movieId] = 0.0;

    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/$fileName';

    try {
      await Dio().download(
        url,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            progressMap[movieId] = received / total * 100;
          }
        },
      );

      // Mark as downloaded
      downloadedItems.add(movieId);

      // Save movie info to SQLite
      await saveMovieFromMap(movie);

      Get.snackbar(
        'Download Complete',
        '$fileName saved to ${dir.path}',
        backgroundColor: Colors.greenAccent,
        colorText: Colors.black,
      );
    } catch (e) {
      Get.snackbar(
        'Download Failed',
        e.toString(),
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      downloadingMap[movieId] = false;
      progressMap[movieId] = 0.0;
    }
  }
}
