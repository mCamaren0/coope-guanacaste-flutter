import 'package:demo_1/shared/models/mantenimiento.dart';

abstract class IApiRepository {
  Future<Mantenimiento> crear(Mantenimiento mantenimiento);
  Future<List<Mantenimiento>> listar();
}
