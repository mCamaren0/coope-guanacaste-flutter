import 'package:cloud_firestore/cloud_firestore.dart';

class MantenimientoFirestore {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<Map<String, dynamic>?> getById(String id) async {
    final snapshot = await firestore.collection("mantenimientos").doc(id).get();
    return snapshot.data();
  }
}
