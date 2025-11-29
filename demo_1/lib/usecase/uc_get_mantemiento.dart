import 'package:demo_1/models/mantenimiento.dart';
import 'package:demo_1/repository/mantenimiento_repository.dart';

class UCGetMantenimiento {
  final MantenimientoRepository repository;

  UCGetMantenimiento(this.repository);

  Future<Mantenimiento?> call(String id) async {
    return await repository.obtener(id);
  }
}
