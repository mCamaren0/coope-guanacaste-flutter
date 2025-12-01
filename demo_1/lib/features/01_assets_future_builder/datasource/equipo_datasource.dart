import 'package:demo_1/shared/models/equipo.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'dart:developer' as developer;

class EquipoDatasource {
  Future<List<Equipo>> loadEquipos() async {
    try {
      //Accede a los assets meidante rootBundle y lodaString para leer el json
      final String response = await rootBundle.loadString(
        "assets/data/equipos.json",
      );
      //Decodificar el string en una List
      final data = json.decode(response) as List;
      developer.log('Equipos loaded: $data');
      return data.map((e) => Equipo.fromJson(e)).toList();
    } catch (ex) {
      developer.log('Error loading equipos: $ex', error: ex);
      return [];
    }
  }
}
