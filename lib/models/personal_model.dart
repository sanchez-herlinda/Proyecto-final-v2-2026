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

  // Convertir objeto a JSON para enviar a Firebase
  Map<String, dynamic> toJson() {
    return {
      "nombre": nombre,
      "fechaNacimiento": fechaNacimiento,
      "puesto": puesto,
      "salario": salario,
    };
  }

  // Crear objeto desde un documento de Firebase
  factory PersonalModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return PersonalModel(
      id: doc.id,
      nombre: data['nombre'] ?? '',
      fechaNacimiento: data['fechaNacimiento'] ?? '',
      puesto: data['puesto'] ?? '',
      salario: data['salario'] ?? '',
    );
  }
}