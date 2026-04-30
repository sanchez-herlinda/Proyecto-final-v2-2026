import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/personal_model.dart';

class FirebaseService {
  // Referencia a la colección en la consola de Firebase
  final CollectionReference _db = FirebaseFirestore.instance.collection('personal');

  // Obtener flujo de datos (Read) - El nombre que busca tu pantalla
  Stream<List<PersonalModel>> getPersonal() {
    return _db.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => PersonalModel.fromFirestore(doc)).toList();
    });
  }

  // Agregar empleado (Create) - El nombre que busca tu pantalla
  Future<void> addPersonal(PersonalModel persona) async {
    await _db.add(persona.toJson());
  }

  // Actualizar empleado (Update) - El nombre que busca tu pantalla
  Future<void> updatePersonal(PersonalModel persona) async {
    if (persona.id != null) {
      await _db.doc(persona.id).update(persona.toJson());
    }
  }

  // Eliminar empleado (Delete)
  Future<void> deletePersonal(String id) async {
    await _db.doc(id).delete();
  }
}