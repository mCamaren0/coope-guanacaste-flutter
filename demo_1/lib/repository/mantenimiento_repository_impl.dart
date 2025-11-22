import 'package:demo_1/api/mantenimiento_api.dart';
import 'package:demo_1/models/mantenimiento.dart';
import 'package:demo_1/repository/mantenimiento_repository.dart';

class MantenimientoRepositoryImpl implements MantenimientoRepository {
  final MantenimientoApi api;

  MantenimientoRepositoryImpl(this.api);

  @override
  Future<Mantenimiento> crear(Mantenimiento mantenimiento) async =>
      await api.create(mantenimiento);

  @override
  Future<List<Mantenimiento>> listar() async {
    return await api.getAll();
  }
}
