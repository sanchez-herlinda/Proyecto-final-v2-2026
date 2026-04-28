import 'package:flutter/material.dart';

class PlatillosScreen extends StatefulWidget {
  const PlatillosScreen({super.key});

  @override
  State<PlatillosScreen> createState() => _PlatillosScreenState();
}

class _PlatillosScreenState extends State<PlatillosScreen> {
  final List<Map<String, dynamic>> _platillos = [
    {"nombre": "Pizza Margherita", "porcion": "Grande", "desc": "Tomate, mozzarella y albahaca.", "precio": 12.0},
  ];

  final TextEditingController _nom = TextEditingController();
  final TextEditingController _por = TextEditingController();
  final TextEditingController _des = TextEditingController();
  final TextEditingController _pre = TextEditingController();

  void _guardar() {
    if (_nom.text.isNotEmpty) {
      setState(() {
        _platillos.add({
          "nombre": _nom.text,
          "porcion": _por.text,
          "desc": _des.text,
          "precio": double.tryParse(_pre.text) ?? 0.0,
        });
      });
      _nom.clear(); _por.clear(); _des.clear(); _pre.clear();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F4F0),
      appBar: AppBar(
        title: const Text("MENÚ GASTRONÓMICO", style: TextStyle(color: Color(0xFF3E2723), letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF3E2723)),
      ),
      body: ListView.builder(
        itemCount: _platillos.length,
        itemBuilder: (context, i) {
          return Card(
            elevation: 0,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Color(0xFFD7CCC8)),
              borderRadius: BorderRadius.circular(4)
            ),
            child: ListTile(
              title: Text(_platillos[i]['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${_platillos[i]['desc']}\nPorción: ${_platillos[i]['porcion']}"),
              trailing: Text("\$${_platillos[i]['precio']}", style: const TextStyle(color: Color(0xFFBF360C), fontWeight: FontWeight.bold)),
              isThreeLine: true,
              onLongPress: () => setState(() => _platillos.removeAt(i)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF558B2F), // Verde Oliva para comida
        onPressed: () => _mostrarModal(context),
        child: const Icon(Icons.restaurant_menu, color: Colors.white),
      ),
    );
  }

  void _mostrarModal(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF9F4F0),
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, top: 20, left: 25, right: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("NUEVO PLATILLO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300, letterSpacing: 2)),
            TextField(controller: _nom, decoration: const InputDecoration(labelText: "Nombre del Platillo")),
            TextField(controller: _por, decoration: const InputDecoration(labelText: "Porción")),
            TextField(controller: _des, decoration: const InputDecoration(labelText: "Descripción")),
            TextField(controller: _pre, decoration: const InputDecoration(labelText: "Precio"), keyboardType: TextInputType.number),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFBF360C), minimumSize: const Size.fromHeight(50)),
              onPressed: _guardar,
              child: const Text("AÑADIR AL MENÚ", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}