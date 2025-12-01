import 'package:demo_1/features/07_bloc_cubit_firestore/repository/i_firestore_repository.dart';
import 'package:demo_1/shared/models/mantenimiento.dart';

class UCUpdateMantenimiento {
  final IFirestoreRepository repository;

  UCUpdateMantenimiento(this.repository);

  Future<void> call(String id, Mantenimiento data) async {
    await repository.actualizar(id, data);
  }
}
