import 'package:demo_1/models/equipo.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class EquipoService {
  Future<List<Equipo>> loadEquipos() async {
    try {
      //Accede a los assets meidante rootBundle y lodaString para leer el json
      final String response = await rootBundle.loadString(
        "assets/data/equipos.json",
      );
      //Decodificar el string en una List
      final data = json.decode(response) as List;
      /*
      List<Equipo> resultado = [];
      for (var o in data) {
        resultado.add(Equipo.fromJson(o));
      }
      return resultado;
      */
      //Serializar desde data a List de Equipo
      await Future.delayed(Duration(seconds: 5));
      return data.map((e) => Equipo.fromJson(e)).toList();
    } catch (ex) {
      print(ex);
      return [];
    }
  }
}
