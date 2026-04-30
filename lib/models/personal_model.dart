import 'package:cloud_firestore/cloud_firestore.dart';

class PersonalModel {
  String? id;
  String nombre;
  String fechaNacimiento;
  String puesto;
  String salario;

  PersonalModel({
    this.id,
    required this.nombre,
    required this.fechaNacimiento,
    required this.puesto,
    required this.salario,
  });

  Map<String, dynamic> toJson() {
    return {
      "nombre": nombre,
      "fechaNacimiento": fechaNacimiento,
      "puesto": puesto,
      "salario": salario,
    };
  }

  factory PersonalModel.fromFirestore(DocumentSnapshot doc) {
    // Usamos 'as Map?' para evitar errores si el documento está vacío
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    
    return PersonalModel(
      id: doc.id,
      // Usamos el operador ?? '' para que si el campo no existe, no rompa la app
      nombre: data['nombre'] ?? 'Sin nombre',
      fechaNacimiento: data['fechaNacimiento'] ?? 'N/A',
      puesto: data['puesto'] ?? 'Sin puesto',
      salario: data['salario']?.toString() ?? '0',
    );
  }
}