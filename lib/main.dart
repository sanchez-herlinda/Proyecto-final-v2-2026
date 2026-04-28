import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const TrattoriaApp());
}

class TrattoriaApp extends StatelessWidget {
  const TrattoriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trattoria CRUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5DC), // Beige/Crema
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513), // Marrón tierra
          primary: const Color(0xFF5D4037),   // Café oscuro
          secondary: const Color(0xFF556B2F), // Verde oliva
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}