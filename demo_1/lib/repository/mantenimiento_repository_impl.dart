import 'package:demo_1/api/mantenimiento_api.dart';
import 'package:demo_1/firestore/mantenimiento_firestore.dart';
import 'package:demo_1/models/mantenimiento.dart';
import 'package:demo_1/repository/mantenimiento_repository.dart';

class MantenimientoRepositoryImpl implements MantenimientoRepository {
  final MantenimientoApi api;
  final MantenimientoFirestore firestore;

  MantenimientoRepositoryImpl(this.api, this.firestore);

  @override
  Future<Mantenimiento> crear(Mantenimiento mantenimiento) async =>
      await api.create(mantenimiento);

  @override
  Future<List<Mantenimiento>> listar() async {
    return await api.getAll();
  }

  @override
  Future<Mantenimiento?> obtener(String id) async {
    final data = await firestore.getById(id);
    if (data != null) {
      return Mantenimiento.fromJson(data);
    }
    return null;
  }
}
