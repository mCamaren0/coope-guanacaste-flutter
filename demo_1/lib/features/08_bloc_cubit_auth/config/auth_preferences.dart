import 'package:shared_preferences/shared_preferences.dart';

class AuthPreferences {
  Future<void> guardarToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<String?> obtenerToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> guardarInspector(String inspector) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('inspector', inspector);
  }

  Future<String?> obtenerInspector() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('inspector');
  }

  Future<void> borrar() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('inspector');
  }
}
