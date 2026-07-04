import 'package:get/get.dart';
import 'package:myapp/DB/MovieDB.dart'; // Ensure 'myapp' matches your real project package name

class Movies {
  int? id;
  String name;      // maps to 'title' in DB
  String type;      // maps to 'type' in DB
  String img;       // maps to 'posterUrl' in DB
  String plans;     // maps to 'plans' in DB

  Movies({
    this.id,
    required this.name, 
    required this.type, 
    required this.img, 
    required this.plans
  });

  // Convert a Map from the SQL Database into a Movies object
  factory Movies.fromSQL(Map<String, dynamic> map) {
    return Movies(
      id: map['id'],
      name: map['title'] ?? '',       
      type: map['type'] ?? '',
      img: map['posterUrl'] ?? '',    
      plans: map['plans'] ?? '',
    );
  }
}

class Datacontrllers extends GetxController {
  // Your reactive list that updates your frontend layout
  var cardItems = <Movies>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadMoviesAndCheckStaticData(); // Fetch items & load dummy data if empty
  }

  // Fetch data and insert 5 static items if database is empty
  void loadMoviesAndCheckStaticData() async {
    try {
      // 1. Fetch current movies from your sqflite helper class
      List<Map<String, dynamic>> rawData = await MovieDB.getMovies();
      
      // 2. If completely empty, insert 5 static test movies automatically
      if (rawData.isEmpty) {
        print("Database is empty! Inserting 5 static test movies...");

        List<Map<String, dynamic>> staticMovies = [
          {
            'title': 'Kung Fu Panda 4',
            'type': 'cartoon', // Lowercase to match your frontend tab!
            'posterUrl': 'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=500',
            'plans': 'Free',
          },
          {
            'title': 'The Grand Budapest Hotel',
            'type': 'Comedy', // Matches your "Comedy" tab
            'posterUrl': 'https://images.unsplash.com/photo-1517604931442-7e0c8ed2963c?w=500',
            'plans': 'Premium',
          },
          {
            'title': 'Mad Max: Fury Road',
            'type': 'Action', // Matches your "Action" tab
            'posterUrl': 'https://images.unsplash.com/photo-1485846234645-a62644f84728?w=500',
            'plans': 'Premium',
          },
          {
            'title': 'The Shawshank Redemption',
            'type': 'Drama', // Matches your "Drama" tab
            'posterUrl': 'https://images.unsplash.com/photo-1440404653325-ab127d49abc1?w=500',
            'plans': 'Free',
          },
          {
            'title': 'Spider-Man: Into the Spider-Verse',
            'type': 'cartoon', // Adds another animation title
            'posterUrl': 'https://images.unsplash.com/photo-1635805737707-575885ab0820?w=500',
            'plans': 'Free',
          },
        ];

        // Safely loop and push items into the database table
        for (var movie in staticMovies) {
          await MovieDB.insertMovie(movie);
        }

        // Re-read data now that it has items inside
        rawData = await MovieDB.getMovies();
      }
      
      // 3. Convert the SQL raw data rows into Movies model objects
      var loadedMovies = rawData.map((map) => Movies.fromSQL(map)).toList();
      
      // 4. Assign to the reactive array to trigger your UI updates
      cardItems.assignAll(loadedMovies);
      
      print("Local Database loaded successfully: ${cardItems.length} movies ready for UI rendering.");
    } catch (e) {
      print("Error loading or seeding movies: $e");
    }
  }

  // Save an item manually
  void addToCart(Movies product) async {
    Map<String, dynamic> sqlMap = {
      'title': product.name,
      'type': product.type,
      'posterUrl': product.img,
      'plans': product.plans,
    };
    
    await MovieDB.insertMovie(sqlMap);
    loadMoviesAndCheckStaticData(); // Reload UI array
  }
}