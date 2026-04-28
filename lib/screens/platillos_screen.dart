import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PlatillosScreen extends StatefulWidget {
  const PlatillosScreen({super.key});

  @override
  State<PlatillosScreen> createState() => _PlatillosScreenState();
}

class _PlatillosScreenState extends State<PlatillosScreen> {
  // Referencia a la colección en Firebase Console
  final CollectionReference _platillos = FirebaseFirestore.instance.collection('platillos');

  // Controladores para capturar el texto
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _porcionCtrl = TextEditingController();
  final TextEditingController _descripcionCtrl = TextEditingController();
  final TextEditingController _precioCtrl = TextEditingController();

  // Función para abrir el formulario (Hoja inferior)
  Future<void> _mostrarFormulario([DocumentSnapshot? documentSnapshot]) async {
    if (documentSnapshot != null) {
      _nombreCtrl.text = documentSnapshot['nombre'];
      _porcionCtrl.text = documentSnapshot['porcion'];
      _descripcionCtrl.text = documentSnapshot['descripcion'];
      _precioCtrl.text = documentSnapshot['precio'].toString();
    }

    await showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: const Color(0xFFFDF5E6), // Color crema para el fondo
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext ctx) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Detalle del Platillo", 
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
              const SizedBox(height: 15),
              _buildTextField(_nombreCtrl, 'Nombre del platillo'),
              _buildTextField(_porcionCtrl, 'Porción (ej: Individual, Para compartir)'),
              _buildTextField(_descripcionCtrl, 'Descripción corta'),
              _buildTextField(_precioCtrl, 'Precio (\$)', isNumber: true),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF556B2F), // Verde Oliva
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: () async {
                    final String nombre = _nombreCtrl.text;
                    final String porcion = _porcionCtrl.text;
                    final String descripcion = _descripcionCtrl.text;
                    final double? precio = double.tryParse(_precioCtrl.text);

                    if (nombre.isNotEmpty && precio != null) {
                      // Si no hay snapshot, creamos nuevo; si hay, actualizamos
                      if (documentSnapshot == null) {
                        await _platillos.add({
                          "nombre": nombre,
                          "porcion": porcion,
                          "descripcion": descripcion,
                          "precio": precio
                        });
                      } else {
                        await _platillos.doc(documentSnapshot.id).update({
                          "nombre": nombre,
                          "porcion": porcion,
                          "descripcion": descripcion,
                          "precio": precio
                        });
                      }

                      _nombreCtrl.clear();
                      _porcionCtrl.clear();
                      _descripcionCtrl.clear();
                      _precioCtrl.clear();
                      Navigator.of(context).pop();
                    }
                  },
                  child: const Text("GUARDAR EN MENÚ", 
                    style: TextStyle(color: Colors.white, letterSpacing: 1.2)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  // Widget auxiliar para los campos de texto
  Widget _buildTextField(TextEditingController controller, String label, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Color(0xFF8B4513)),
          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD2B48C))),
          focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF8B4513))),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MENÚ ITALIANO", style: TextStyle(letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: StreamBuilder(
        stream: _platillos.snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot) {
          if (streamSnapshot.hasData) {
            return ListView.builder(
              itemCount: streamSnapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final DocumentSnapshot documentSnapshot = streamSnapshot.data!.docs[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 0,
                  color: const Color(0xFFFFF8DC), // Cornsilk
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: Color(0xFFD2B48C), width: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    title: Text(documentSnapshot['nombre'], 
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(documentSnapshot['descripcion']),
                        const SizedBox(height: 4),
                        Text("Porción: ${documentSnapshot['porcion']}", style: const TextStyle(fontStyle: FontStyle.italic)),
                        Text("\$${documentSnapshot['precio']}", 
                          style: const TextStyle(color: Color(0xFFA0522D), fontWeight: FontWeight.bold)),
                      ],
                    ),
                    trailing: SizedBox(
                      width: 100,
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit_outlined, color: Color(0xFF556B2F)),
                            onPressed: () => _mostrarFormulario(documentSnapshot),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Color(0xFFCD5C5C)),
                            onPressed: () => _platillos.doc(documentSnapshot.id).delete(),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator(color: Color(0xFF8B4513)));
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFA0522D), // Terracota
        onPressed: () => _mostrarFormulario(),
        child: const Icon(Icons.restaurant_menu, color: Colors.white),
      ),
    );
  }
}