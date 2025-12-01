import 'package:demo_1/features/06_bloc_cubit_api/api/mantenimiento_api.dart';
import 'package:demo_1/shared/models/mantenimiento.dart';
import 'package:demo_1/features/06_bloc_cubit_api/repository/i_api_repository.dart';

class ApiRepository implements IApiRepository {
  final MantenimientoApi api;

  ApiRepository(this.api);

  @override
  Future<Mantenimiento> crear(Mantenimiento mantenimiento) async =>
      await api.create(mantenimiento);

  @override
  Future<List<Mantenimiento>> listar() async {
    return await api.getAll();
  }
}
