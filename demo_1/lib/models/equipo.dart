// To parse this JSON data, do
//
//     final equipo = equipoFromJson(jsonString);

import 'dart:convert';

Equipo equipoFromJson(String str) => Equipo.fromJson(json.decode(str));

String equipoToJson(Equipo data) => json.encode(data.toJson());

class Equipo {
  String id;
  String nombre;
  String ubicacion;
  String capacidad;
  String tipo;
  String fabricante;
  int anioInstalacion;
  String foto;

  Equipo({
    required this.id,
    required this.nombre,
    required this.ubicacion,
    required this.capacidad,
    required this.tipo,
    required this.fabricante,
    required this.anioInstalacion,
    required this.foto,
  });

  factory Equipo.fromJson(Map<String, dynamic> json) => Equipo(
    id: json["id"],
    nombre: json["nombre"],
    ubicacion: json["ubicacion"],
    capacidad: json["capacidad"],
    tipo: json["tipo"],
    fabricante: json["fabricante"],
    anioInstalacion: json["anioInstalacion"],
    foto: json["foto"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "nombre": nombre,
    "ubicacion": ubicacion,
    "capacidad": capacidad,
    "tipo": tipo,
    "fabricante": fabricante,
    "anioInstalacion": anioInstalacion,
    "foto": foto,
  };
}
