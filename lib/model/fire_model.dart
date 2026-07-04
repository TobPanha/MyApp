import 'package:cloud_firestore/cloud_firestore.dart';

class Movie {
  final String title;
  final String description;
  final String posterUrl;
  final String actors;
  final String director;
  final String release;
  final String rate;
  final String trailer;
  final String time;
  final String type;
  final String plans;

  Movie({
    required this.title,
    required this.description,
    required this.posterUrl,
    required this.actors,
    required this.director,
    required this.release,
    required this.rate,
    required this.trailer,
    required this.time,
    required this.type,
    required this.plans,
  });

  factory Movie.fromMap(Map<String, dynamic> data) {
    return Movie(
      title: data['title'] ?? '',
      description: data['des'] ?? '',
      posterUrl: data['posterUrl'] ?? '',
      actors: data['Actors'] ?? '',
      director: data['Director'] ?? '',
      release: data['Release'] ?? '',
      rate: data['rating']?.toString() ?? '',
      trailer: data['trailerUrl'] ?? '',
      time: data['Duration'] ?? '',
      type: data['categories'] ?? '',
      plans: data['Plans'] ?? '',
    );
  }

  factory Movie.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Movie.fromMap(data);
  }
}