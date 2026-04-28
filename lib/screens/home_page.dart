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
              style: TextStyle(fontSize: 30, letterSpacing: 5, color: Color(0xFF5D4037))),
            const SizedBox(height: 50),
            _botonMenu(context, "PERSONAL", const PersonalScreen()),
            const SizedBox(height: 20),
            _botonMenu(context, "PLATILLOS", const PlatillosScreen()),
          ],
        ),
      ),
    );
  }

  Widget _botonMenu(BuildContext context, String titulo, Widget pagina) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFA0522D),
        fixedSize: const Size(200, 50),
      ),
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => pagina)),
      child: Text(titulo, style: const TextStyle(color: Colors.white)),
    );
  }
}