import 'package:demo_1/models/mantenimiento.dart';

abstract class MantenimientoRepository {
  Future<Mantenimiento> crear(Mantenimiento mantenimiento);
  Future<List<Mantenimiento>> listar();
  Future<Mantenimiento?> obtener(String id);
}
