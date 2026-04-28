import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PersonalScreen extends StatefulWidget {
  const PersonalScreen({super.key});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  final CollectionReference _personal = FirebaseFirestore.instance.collection('personal');
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _puestoCtrl = TextEditingController();
  final TextEditingController _salarioCtrl = TextEditingController();

  Future<void> _createOrUpdate([DocumentSnapshot? documentSnapshot]) async {
    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext ctx) {
        return Padding(
          padding: EdgeInsets.only(top: 20, left: 20, right: 20, bottom: MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre Completo')),
              TextField(controller: _puestoCtrl, decoration: const InputDecoration(labelText: 'Puesto')),
              TextField(controller: _salarioCtrl, decoration: const InputDecoration(labelText: 'Salario'), keyboardType: TextInputType.number),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF556B2F)),
                onPressed: () async {
                  await _personal.add({
                    "nombre": _nombreCtrl.text,
                    "puesto": _puestoCtrl.text,
                    "salario": double.parse(_salarioCtrl.text),
                    "fecha_nacimiento": "2026-04-28" // Simulación de fecha
                  });
                  _nombreCtrl.clear();
                  Navigator.of(context).pop();
                },
                child: const Text("Guardar Personal", style: TextStyle(color: Colors.white)),
              )
            ],
          ),
        );
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nómina Personal"), backgroundColor: Colors.transparent),
      body: StreamBuilder(
        stream: _personal.snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot) {
          if (streamSnapshot.hasData) {
            return ListView.builder(
              itemCount: streamSnapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final doc = streamSnapshot.data!.docs[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  color: const Color(0xFFFFF8DC),
                  child: ListTile(
                    title: Text(doc['nombre']),
                    subtitle: Text("${doc['puesto']} | \$${doc['salario']}"),
                    trailing: IconButton(icon: const Icon(Icons.delete_outline), onPressed: () => _personal.doc(doc.id).delete()),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFA0522D),
        onPressed: () => _createOrUpdate(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}