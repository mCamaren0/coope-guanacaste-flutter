import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demo_1/core/constants.dart';

class MantenimientoFirestore {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<Map<String, dynamic>?> getById(String id) async {
    final snapshot = await firestore.collection(collectionPath).doc(id).get();
    return snapshot.data();
  }

  Future<void> update(String id, Map<String, dynamic> data) async {
    // set actualiza todo el documento,
    // mientras que update solo los campos proporcionados
    await firestore.collection(collectionPath).doc(id).update(data);
  }
}
