import 'package:demo_1/features/08_bloc_cubit_auth/config/auth_preferences.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_auth_local_datasource.dart';

class AuthLocalDataSource implements IAuthLocalDataSource {
  final AuthPreferences authPreferences;

  AuthLocalDataSource(this.authPreferences);

  @override
  Future<void> guardarToken(String token) async {
    await authPreferences.guardarToken(token);
  }

  @override
  Future<String?> obtenerToken() async {
    return await authPreferences.obtenerToken();
  }

  @override
  Future<void> guardarInspector(String inspector) async {
    await authPreferences.guardarInspector(inspector);
  }

  @override
  Future<String?> obtenerInspector() async {
    return await authPreferences.obtenerInspector();
  }

  @override
  Future<void> borrar() async {
    await authPreferences.borrar();
  }
}
