import 'package:demo_1/features/07_bloc_cubit_firestore/data/mantenimiento_firestore.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/repository/i_firestore_repository.dart';
import 'package:demo_1/shared/models/mantenimiento.dart';

class FirestoreRepository implements IFirestoreRepository {
  final MantenimientoFirestore firestore;

  FirestoreRepository(this.firestore);

  @override
  Future<Mantenimiento?> obtener(String id) async {
    final data = await firestore.getById(id);
    if (data != null) {
      return Mantenimiento.fromJson(data);
    }
    return null;
  }

  @override
  Future<void> actualizar(String id, Mantenimiento data) async {
    await firestore.update(id, data.toJsonUpdate());
  }
}
