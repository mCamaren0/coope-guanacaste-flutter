import 'package:demo_1/shared/models/mantenimiento.dart';

abstract class IFirestoreRepository {
  Future<Mantenimiento?> obtener(String id);
  Future<void> actualizar(String id, Mantenimiento data);
}
