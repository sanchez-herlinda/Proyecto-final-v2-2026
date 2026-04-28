import 'package:flutter/material.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const MiRestauranteApp());
}

class MiRestauranteApp extends StatelessWidget {
  const MiRestauranteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Restaurante Italiano',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5DC), // Beige
        primaryColor: const Color(0xFF8B4513), // Tierra
      ),
      home: const HomePage(),
    );
  }
}