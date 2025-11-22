import 'package:demo_1/models/mantenimiento.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MantenimientoApi {
  final String baseUrl =
      'https://us-central1-trifasic-backend-4dc04.cloudfunctions.net/api';

  Future<List<Mantenimiento>> getAll() async {
    // Dirección del endpoint de la API
    final uri = Uri.parse('$baseUrl/mantenimientos');
    // Realizar la petición GET
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as List;
      return data.map((e) => Mantenimiento.fromJson(e)).toList();
    }
    throw Exception('Error al consultar mantenimientos');
  }

  Future<Mantenimiento> getById(String id) async {
    final uri = Uri.parse('$baseUrl/mantenimientos/$id');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Mantenimiento.fromJson(data);
    }
    throw Exception('Error al consultar mantenimiento por ID');
  }

  Future<Mantenimiento> create(Mantenimiento mantenimiento) async {
    final uri = Uri.parse('$baseUrl/mantenimiento');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(mantenimiento.toJsonCreate()),
    );

    if (response.statusCode == 201) {
      final data = json.decode(response.body);
      return Mantenimiento.fromJson(
        data["mantenimiento"] as Map<String, dynamic>,
      );
    }
    throw Exception('Error al crear mantenimiento');
  }

  Future<Mantenimiento> update(Mantenimiento mantenimiento) async {
    final uri = Uri.parse('$baseUrl/mantenimientos/${mantenimiento.id}');
    final response = await http.put(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(mantenimiento.toJson()),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Mantenimiento.fromJson(data);
    }
    throw Exception('Error al actualizar mantenimiento');
  }

  Future<void> delete(String id) async {
    final uri = Uri.parse('$baseUrl/mantenimientos/$id');
    final response = await http.delete(uri);

    if (response.statusCode != 204) {
      throw Exception('Error al eliminar mantenimiento');
    }
  }
}
