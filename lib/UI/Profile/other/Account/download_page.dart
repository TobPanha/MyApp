import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/Controller/Download_controller.dart';
import 'package:myapp/UI/Profile/other/Account/member_controller.dart';

class DownloadPage extends StatelessWidget {
  DownloadPage({super.key});

  final controller = Get.put(Downloadcontroller());
  final membershipController = Get.find<MembershipController>();

  @override
  Widget build(BuildContext context) {
    // Load downloads once when building
    controller.loadDownloads();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'Downloads',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF1E1E1E),
      ),
      body: Obx(() {
        if (controller.downloads.isEmpty) {
          return const Center(
            child: Text(
              'No downloads yet',
              style: TextStyle(color: Colors.white70),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.downloads.length,
          itemBuilder: (context, index) {
            final movie = controller.downloads[index];
            final title = movie['title'] ?? '';
            final plans = movie['plans'] ?? 'Free';
            final posterUrl = movie['posterUrl'] ?? '';

            final isDownloaded = controller.downloadedItems.contains(title);
            final canDownload = membershipController.isPurchased(plans);

            return Card(
              color: Colors.grey[900],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: posterUrl.isNotEmpty
                      ? Image.network(
                          posterUrl,
                          width: 60,
                          height: 90,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.movie, color: Colors.white, size: 50),
                ),
                title: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  plans,
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Obx(() {
                      final movieId = title;
                      final isDownloading =
                          controller.downloadingMap[movieId] == true;
                      final progress =
                          controller.progressMap[movieId] ?? 0.0;
                      final downloaded =
                          controller.downloadedItems.contains(movieId);

                      if (isDownloading) {
                        return SizedBox(
                          width: 36,
                          height: 36,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                value: progress / 100,
                                color: Colors.cyan,
                                strokeWidth: 3,
                              ),
                              const Icon(
                                Icons.downloading,
                                color: Colors.cyan,
                                size: 20,
                              ),
                            ],
                          ),
                        );
                      }

                      if (downloaded) {
                        return const Icon(
                          Icons.download_done,
                          color: Colors.greenAccent,
                          size: 28,
                        );
                      }

                      if (!canDownload) {
                        return const Icon(
                          Icons.lock,
                          color: Colors.redAccent,
                          size: 28,
                        );
                      }

                      return CircleAvatar(
                        backgroundColor: Colors.blueGrey[900],
                        radius: 22,
                        child: IconButton(
                          icon: const Icon(
                            Icons.download,
                            color: Colors.cyan,
                            size: 22,
                          ),
                          onPressed: () => controller.downloadFile(movie),
                        ),
                      );
                    }),
                    const SizedBox(width: 20),
                    CircleAvatar(
                      backgroundColor: Colors.blueGrey[900],
                      radius: 22,
                      child: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.redAccent,
                          size: 22,
                        ),
                        onPressed: () {
                          if (movie['id'] != null) {
                            controller.deleteDownload(movie['id']);
                          } else {
                            Get.snackbar(
                              'Error',
                              'Movie ID not found',
                              backgroundColor: Colors.redAccent,
                              colorText: Colors.white,
                            );
                          }
                        },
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
