import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_page.dart';

void main() async {
  // 1. Asegura que los widgets de Flutter estén cargados
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializa Firebase con tus credenciales de Web
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAsh1Zrmpjr67rr3h8GpGiuJ6oO6M7q7Qs",
      authDomain: "bdcrudrestaurante.firebaseapp.com",
      projectId: "bdcrudrestaurante",
      storageBucket: "bdcrudrestaurante.firebasestorage.app",
      messagingSenderId: "1008385277046",
      appId: "1:1008385277046:web:d0ebfd0ec41e327b88b357",
    ),
  );

  runApp(const LaRomaApp());
}

class LaRomaApp extends StatelessWidget {
  const LaRomaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Restaurante La ROMA',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3E2723)),
      ),
      home: const HomePage(),
    );
  }
}