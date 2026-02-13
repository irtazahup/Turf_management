import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';

class TurfController extends GetxController {
  final SupabaseClient _client = Supabase.instance.client;
  RxBool isLoading = false.obs;

  // This function will handle the complex task of uploading images
  // and then saving the turf metadata to the DB.
  Future<void> addTurf({
    required String name,
    required String category,
    required double lat,
    required double lng,
    required double price,
    required double advance,
    required List<File> imageFiles,
  }) async {
    isLoading.value = true;
    try {
      List<String> imageUrls = [];

      // 1. Upload Images to Supabase Storage
      for (var file in imageFiles) {
        final fileName = DateTime.now().millisecondsSinceEpoch.toString();
        final path = 'turf_images/$fileName';
        await _client.storage.from('turf-images').upload(path, file);
        final url = _client.storage.from('turf-images').getPublicUrl(path);
        imageUrls.add(url);
      }

      // 2. Insert into PostgreSQL with PostGIS Point
      // Note: we use 'POINT(lng lat)' format for PostGIS
      await _client.from('turfs').insert({
        'owner_id': _client.auth.currentUser!.id,
        'name': name,
        'category': category,
        'hourly_rate': price,
        'advance_amount': advance,
        'images': imageUrls,
        'location': 'POINT($lng $lat)',
        'is_active': true,
      });

      Get.back(); // Go back to dashboard
      Get.snackbar("Success", "Turf registered successfully!");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
