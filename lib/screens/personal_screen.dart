import 'package:flutter/material.dart';
import 'home_page.dart';
import '../services/firebase_service.dart';
import '../models/personal_model.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key});
  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  final FirebaseService _service = FirebaseService();
  final _n = TextEditingController();
  final _f = TextEditingController();
  final _p = TextEditingController();
  final _s = TextEditingController();

  void _abrirCRUD([PersonalModel? persona]) {
    if (persona != null) {
      _n.text = persona.nombre;
      _f.text = persona.fechaNacimiento;
      _p.text = persona.puesto;
      _s.text = persona.salario;
    } else {
      _n.clear(); _f.clear(); _p.clear(); _s.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFAF7F2),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 30, left: 25, right: 25
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("GESTIÓN DE EMPLEADO", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold, color: Colors.brown)),
            TextField(controller: _n, decoration: const InputDecoration(labelText: "Nombre Completo")),
            TextField(controller: _f, decoration: const InputDecoration(labelText: "Fecha Nacimiento")),
            TextField(controller: _p, decoration: const InputDecoration(labelText: "Puesto")),
            TextField(controller: _s, decoration: const InputDecoration(labelText: "Salario"), keyboardType: TextInputType.number),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3E2723), minimumSize: const Size.fromHeight(50)),
              onPressed: () async {
                final nuevaPersona = PersonalModel(
                  id: persona?.id,
                  nombre: _n.text,
                  fechaNacimiento: _f.text,
                  puesto: _p.text,
                  salario: _s.text,
                );

                if (persona == null) {
                  await _service.addPersonal(nuevaPersona);
                } else {
                  await _service.updatePersonal(nuevaPersona);
                }
                Navigator.pop(context);
              },
              child: const Text("GUARDAR", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Color(0xFF3E2723)),
          onPressed: () => Navigator.pop(context)
        ),
        title: const LogoLaRoma(mainSize: 22, smallSize: 10),
      ),
      body: StreamBuilder<List<PersonalModel>>(
        stream: _service.getPersonal(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text("No hay personal."));

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, i) {
              final persona = snapshot.data![i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  title: Text(persona.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("${persona.puesto} | ${persona.salario}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.edit_outlined), onPressed: () => _abrirCRUD(persona)),
                      IconButton(icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => _service.deletePersonal(persona.id!)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF704214),
        onPressed: () => _abrirCRUD(),
        child: const Icon(Icons.person_add_alt_1, color: Colors.white),
      ),
    );
  }
}