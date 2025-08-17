// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_project/views/home_screen.dart';
import 'package:new_project/views/order_detail_screen.dart';


import ' routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Your App Name',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: AppRoutes.ONBOARDING,
      getPages: AppPages.pages,
      // Optional: Add unknown route handler
      unknownRoute: GetPage(
        name: '/not-found',
        page: () => OrderDetailScreen(),
      ),
    );
  }
}