abstract class IAuthLocalDataSource {
  Future<void> guardarToken(String token);
  Future<String?> obtenerToken();
  Future<void> guardarInspector(String inspector);
  Future<String?> obtenerInspector();
  Future<void> borrar();
}
