import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ClearCachePage extends StatelessWidget {
  const ClearCachePage({super.key});

  void showClearCacheDialog(BuildContext context) {
    Get.defaultDialog(
      title: 'Clear Cache',
      middleText: 'Are you sure you want to clear all cached data?',
      backgroundColor: Colors.grey[900],
      titleStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      middleTextStyle: const TextStyle(color: Colors.white70, fontSize: 16),
      confirm: ElevatedButton.icon(
        icon: const Icon(Icons.check,color: Colors.white,),
        label: const Text('Yes', style: TextStyle(color: Colors.white),),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () async {
          Get.back(); // Close dialog
          await Future.delayed(const Duration(milliseconds: 500)); // fake delay
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Cache cleared successfully!'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
      cancel: ElevatedButton.icon(
        icon: const Icon(Icons.close,color: Colors.white,),
        label: const Text('No', style: TextStyle(color: Colors.white),),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[700],
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => Get.back(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        
        title: const Text('Clear Cache', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF121212),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            const Icon(Icons.delete_forever, color: Colors.redAccent, size: 28),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Clear Cache',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => showClearCacheDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Clear',style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
      ),
    );
  }
}
