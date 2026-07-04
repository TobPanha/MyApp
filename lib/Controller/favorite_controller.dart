import 'package:get/get.dart';
import 'package:myapp/DB/favoriteDB.dart';

class FavoriteController extends GetxController {
  var movies = <Map<String, dynamic>>[].obs;
  var isFavorited = false.obs;

  FavoriteController();

  @override
  void onInit() {
    super.onInit();
    loadMovies();
  }

  // Load all movies for Favorite Page
  Future<void> loadMovies() async {
    movies.value = await MovieDB.getMovies();
  }

  // 🔹 Check if a specific movie is favorited
  Future<void> checkFavorite(String title) async {
    final dbMovies = await MovieDB.getMovies();
    // Filter by title
    final exists = dbMovies.any((movie) => movie['title'] == title);
    isFavorited.value = exists;
  }

  // Toggle favorite for a specific movie
  Future<void> toggleFavorite(Map<String, dynamic> movieData) async {
    if (isFavorited.value) {
      final dbMovies = await MovieDB.getMovies();
      final match = dbMovies.firstWhereOrNull((m) => m['title'] == movieData['title']);
      if (match != null) await MovieDB.deleteMovie(match['id']);
      isFavorited.value = false;
    } else {
      await MovieDB.insertMovie(movieData);
      isFavorited.value = true;
    }
    loadMovies(); // refresh list for Favorite Page
  }

  Future<void> deleteMovie(int id) async {
    await MovieDB.deleteMovie(id);
    loadMovies();
  }
}
