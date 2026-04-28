import 'package:flutter/material.dart';
import 'personal_screen.dart';
import 'platillos_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("ITALIAN GUSTO", 
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.w300, letterSpacing: 4, color: Color(0xFF5D4037))),
            const SizedBox(height: 60),
            _buildMenuButton(context, "PERSONAL", Icons.badge_outlined, const PersonalScreen()),
            const SizedBox(height: 20),
            _buildMenuButton(context, "PLATILLOS", Icons.restaurant_outlined, const PlatillosScreen()),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String title, IconData icon, Widget screen) {
    return SizedBox(
      width: 250,
      height: 60,
      child: OutlinedButton.icon(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
        icon: Icon(icon, color: const Color(0xFF8B4513)),
        label: Text(title, style: const TextStyle(color: Color(0xFF5D4037), fontWeight: FontWeight.bold)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFF8B4513)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)), // Diseño cuadrado/minimalista
        ),
      ),
    );
  }
}