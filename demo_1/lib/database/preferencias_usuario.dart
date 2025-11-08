import 'package:shared_preferences/shared_preferences.dart';

class PreferenciasUsuario {
  static final PreferenciasUsuario instance = PreferenciasUsuario._init();
  PreferenciasUsuario._init();

  // Métodos para guardar y obtener el estado de la inspección
  Future<void> guardarEstadoInspeccion(bool estado) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('estado_inspeccion', estado);
  }

  Future<bool> obtenerEstadoInspeccion() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('estado_inspeccion') ?? false;
  }
}
