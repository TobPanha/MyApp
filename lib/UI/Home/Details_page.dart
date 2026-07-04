import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/favorite_controller.dart';
import 'package:myapp/Controller/storyline_ontroller.dart';
import 'package:myapp/DB/favoriteDB.dart';
import 'package:myapp/UI/Home/other/Booking/timebooking.dart';
import 'package:myapp/UI/Home/other/youtube_treiler.dart';
import 'package:url_launcher/url_launcher.dart';

class Detailspage extends StatelessWidget {
  final String title;
  final String description;
  final String posterUrl;
  final String rate;
  final String trailer;
  final String actors;
  final String director;
  final String release;
  final String time;
  final String type;
  final String plans;
  const Detailspage({
    super.key,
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

  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      print('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final StoryController storyController = Get.put(StoryController());
    final controller = Get.put(FavoriteController());
    controller.checkFavorite(title);

    return Scaffold(
      body: Stack(
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.75),
              BlendMode.darken,
            ),
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(posterUrl),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.45),
                    BlendMode.darken,
                  ),
                ),
              ),
            ),
          ),
          // Foreground content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //appbar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Get.back(),
                          icon: Icon(
                            Icons.arrow_back_ios,
                            size: 28,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            await controller.toggleFavorite({
                              'title': title,
                              'description': description,
                              'posterUrl': posterUrl,
                              'rate': rate,
                              'trailer': trailer,
                              'actors': actors,
                              'director': director,
                              'release': release,
                              'time': time,
                              'type': type,
                              'plans': plans,
                            });
                          },
                          child: CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.transparent,
                            child: Obx(
                              () => Icon(
                                controller.isFavorited.value
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: controller.isFavorited.value
                                    ? Colors.pink
                                    : Colors.grey,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),
                  //poster
                  Center(
                    child: Container(
                      width: 200,
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(posterUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  //date, time and action
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        des1(icons: Icons.date_range, text: "$release"),
                        Text(
                          '|',
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                        des1(icons: Icons.timer, text: "$time minutes"),
                        Text(
                          '|',
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                        des1(icons: Icons.movie, text: "${type.trim()}"),
                      ],
                    ),
                  ),
                  //rate
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: Text(
                        '⭐ $rate',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.amber,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  //play, download and share
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Get.to(
                              YoutubeTreiler(
                                trailerUrl: trailer,
                                actors: actors,
                                description: description,
                                director: director,
                                release: release,
                                time: time,
                                title: title,
                                type: type,
                              ),
                            );
                          },

                          icon: const Icon(Icons.play_arrow, size: 28),
                          label: const Text(
                            'Play Trailer',
                            style: TextStyle(fontSize: 20),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                            elevation: 4,
                            minimumSize: const Size(140, 55),
                          ),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.blueGrey[900],
                          radius: 28,
                          child: IconButton(
                            onPressed: () async {
                              final item = {
                                'title': title,
                                'description': description,
                                'posterUrl': posterUrl,
                                'rate': rate,
                                'trailer': trailer,
                                'actors': actors,
                                'director': director,
                                'release': release,
                                'time': time,
                                'type': type,
                                'plans': plans,
                              };

                              Get.snackbar(
                                'Downloaded',
                                '${item['title']} has been saved!',
                                backgroundColor: Colors.greenAccent,
                                colorText: Colors.black,
                              );

                              await MovieDB.insertMovie(item);
                            },
                            icon: const Icon(
                              Icons.download,
                              color: Colors.cyan,
                              size: 28,
                            ),
                          ),
                        ),

                        CircleAvatar(
                          backgroundColor: Colors.blueGrey[900],
                          radius: 28,
                          child: IconButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  title: Text('Share with Friends'),
                                  content: Text(
                                    'Choose a platform to share this content:',
                                  ),
                                  actionsAlignment: MainAxisAlignment.center,
                                  actions: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            openUrl("https://facebook.com");
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue[800],
                                            shape: CircleBorder(),
                                            padding: EdgeInsets.all(16),
                                          ),
                                          child: Icon(
                                            Icons.facebook,
                                            color: Colors.white,
                                          ),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            openUrl("https://messenger.com");
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blue[400],
                                            shape: CircleBorder(),
                                            padding: EdgeInsets.all(16),
                                          ),
                                          child: Icon(
                                            Icons.messenger,
                                            color: Colors.white,
                                          ),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            openUrl("https://telegram.org");
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.blueAccent,
                                            shape: CircleBorder(),
                                            padding: EdgeInsets.all(16),
                                          ),
                                          child: Icon(
                                            Icons.telegram,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.ios_share,
                              color: Colors.cyan,
                              size: 28,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  //story line
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Story Line',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Obx(
                          () => GestureDetector(
                            onTap: storyController.toggleExpanded,
                            child: Text(
                              description,
                              maxLines: storyController.isExpanded.value
                                  ? null
                                  : 7,
                              overflow: storyController.isExpanded.value
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 15,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 8),
                        Text(
                          'Director',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          director,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Actors',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          actors,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Choose Movie Time',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                        Timebooking(image: posterUrl, title: title),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget des1({required IconData icons, required String text}) {
  return Row(
    children: [
      Icon(icons, size: 20, color: Colors.white),
      SizedBox(width: 5),
      Text(text, style: TextStyle(fontSize: 20, color: Colors.white)),
    ],
  );
}
