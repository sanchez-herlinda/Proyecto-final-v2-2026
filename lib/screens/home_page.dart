import 'package:flutter/material.dart';
import 'personal_screen.dart'; // Importación directa porque están en la misma carpeta

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle, 
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)]
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  'https://images.unsplash.com/photo-1552832230-c0197dd311b5?q=80&w=300&h=300&fit=crop',
                  width: 170, height: 170, fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 25),
            const LogoLaRoma(mainSize: 48, smallSize: 20),
            const SizedBox(height: 60),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF704214)),
                fixedSize: const Size(250, 50),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (context) => const PersonalScreen())
              ),
              child: const Text(
                "PERSONAL", 
                style: TextStyle(color: Color(0xFF704214), letterSpacing: 4, fontWeight: FontWeight.w300)
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LogoLaRoma extends StatelessWidget {
  final double mainSize;
  final double smallSize;
  const LogoLaRoma({super.key, required this.mainSize, required this.smallSize});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("La", style: TextStyle(fontSize: smallSize, fontStyle: FontStyle.italic, color: const Color(0xFF3E2723))),
        Text(" ROMA", style: TextStyle(fontSize: mainSize, fontWeight: FontWeight.bold, letterSpacing: 2, color: const Color(0xFF3E2723))),
      ],
    );
  }
}