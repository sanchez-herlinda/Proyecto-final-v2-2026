import 'package:flutter/material.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  // Simulación de base de datos local
  final List<Map<String, dynamic>> _personal = [
    {
      "nombre": "Giovanni Rossi",
      "fecha_nacimiento": "15/05/1990",
      "puesto": "Chef Ejecutivo",
      "salario": 3200.0
    },
  ];

  final TextEditingController _nom = TextEditingController();
  final TextEditingController _fec = TextEditingController();
  final TextEditingController _pue = TextEditingController();
  final TextEditingController _sal = TextEditingController();

  void _guardar() {
    if (_nom.text.isNotEmpty && _fec.text.isNotEmpty) {
      setState(() {
        _personal.add({
          "nombre": _nom.text,
          "fecha_nacimiento": _fec.text,
          "puesto": _pue.text,
          "salario": double.tryParse(_sal.text) ?? 0.0,
        });
      });
      _nom.clear(); _fec.clear(); _pue.clear(); _sal.clear();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F4F0), // Fondo Crema Papel
      appBar: AppBar(
        title: const Text("GESTIÓN DE PERSONAL", style: TextStyle(color: Color(0xFF3E2723), letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF3E2723)),
      ),
      body: ListView.builder(
        itemCount: _personal.length,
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
              title: Text(_personal[i]['nombre'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${_personal[i]['puesto']} | Nac: ${_personal[i]['fecha_nacimiento']}"),
              trailing: Text("\$${_personal[i]['salario']}", style: const TextStyle(color: Color(0xFF558B2F), fontWeight: FontWeight.bold)),
              onLongPress: () => setState(() => _personal.removeAt(i)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFBF360C), // Terracota Oscuro
        onPressed: () => _mostrarModal(context),
        child: const Icon(Icons.add, color: Colors.white),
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
            const Text("NUEVO EMPLEADO", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300, letterSpacing: 2)),
            const SizedBox(height: 15),
            TextField(controller: _nom, decoration: const InputDecoration(labelText: "Nombre Completo")),
            TextField(controller: _fec, decoration: const InputDecoration(labelText: "Fecha Nacimiento (AAAA-MM-DD)")),
            TextField(controller: _pue, decoration: const InputDecoration(labelText: "Puesto")),
            TextField(controller: _sal, decoration: const InputDecoration(labelText: "Salario"), keyboardType: TextInputType.number),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D4037), minimumSize: const Size.fromHeight(50)),
              onPressed: _guardar,
              child: const Text("REGISTRAR", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}