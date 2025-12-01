import 'package:shared_preferences/shared_preferences.dart';

// Clase para manejar las preferencias de usuario utilizando SharedPreferences (K, V)
// Singleton para asegurar una única instancia en toda la aplicación
class PreferenciasUsuario {
  static final PreferenciasUsuario instance = PreferenciasUsuario._init();
  PreferenciasUsuario._init();

  // Método para guardar el estado de inspección
  Future<void> guardarEstadoInspeccion(bool estado) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('estado_inspeccion', estado);
  }

  // Método para obtener el estado de inspección
  Future<bool> obtenerEstadoInspeccion() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('estado_inspeccion') ?? false;
  }
}
