import 'dart:developer';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

class UploadImageService {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://hxucitcokaztrtcmtdzs.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imh4dWNpdGNva2F6dHJ0Y210ZHpzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTM1ODE4NzIsImV4cCI6MjA2OTE1Nzg3Mn0.1vN6y0uoOqOIwuQuMlYrW-ThD0ejvajT6ecyEVZw5bI',
    );
  }

  static Future<String?> uploadImage(File imageFile) async {
    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final extension = imageFile.path.split('.').last;
      final imageName = 'image_$timestamp.$extension';

      final supabase = Supabase.instance.client;

      await supabase.storage.from('image').upload('Uploade/$imageName', imageFile);

      return supabase.storage.from('image').getPublicUrl('Uploade/$imageName');
    } catch (e) {
      log('Upload Error: $e');
      return null;
    }
  }
}
