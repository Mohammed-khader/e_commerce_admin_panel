import 'package:e_commerce_admin_panel/core/services/upload_image_service.dart';
import 'package:e_commerce_admin_panel/features/home/view/home_view.dart';
import 'package:e_commerce_admin_panel/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UploadImageService.initialize();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const EcommerceAdminPanel());
}

class EcommerceAdminPanel extends StatelessWidget {
  const EcommerceAdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
        ),
        body: const HomeView(),
      ),
    );
  }
}
