import 'package:demo_1/core/utils.dart';
import 'package:equatable/equatable.dart';

class Mantenimiento extends Equatable {
  final String? id;
  final String equipoId;
  final String descripcion;
  final String prioridad; // Alta, Media, Baja
  final String tipo; // Preventivo, Correctivo
  final String estado; // Pendiente, En Progreso, Completado
  final List<String> fallas; //Calentamiento, ruido, vibración, otros
  final DateTime? fechaCreacion;
  final DateTime? fechaModificacion;
  final String inspectorId;
  final String? fotoInicialUrl;
  final String? fotoFinalUrl;

  const Mantenimiento({
    this.id,
    required this.equipoId,
    required this.descripcion,
    required this.prioridad,
    required this.tipo,
    required this.estado,
    required this.fallas,
    this.fechaCreacion,
    this.fechaModificacion,
    required this.inspectorId,
    this.fotoInicialUrl,
    this.fotoFinalUrl,
  });

  factory Mantenimiento.fromJson(Map<String, dynamic> json) => Mantenimiento(
    id: json["id"],
    equipoId: json["equipoId"],
    descripcion: json["descripcion"],
    prioridad: json["prioridad"],
    tipo: json["tipo"],
    estado: json["estado"],
    fallas: List<String>.from(json["fallas"].map((x) => x)),
    fechaCreacion: Utils.parseTimestamp(json["fechaCreacion"]),
    fechaModificacion: Utils.parseTimestamp(json["fechaModificacion"]),
    inspectorId: json["inspectorId"],
    fotoInicialUrl: json["fotoInicialUrl"],
    fotoFinalUrl: json["fotoFinalUrl"],
  );

  Mantenimiento copyWith({
    String? id,
    String? equipoId,
    String? descripcion,
    String? prioridad,
    String? tipo,
    String? estado,
    List<String>? fallas,
    DateTime? fechaCreacion,
    DateTime? fechaModificacion,
    String? inspectorId,
    String? fotoInicialUrl,
    String? fotoFinalUrl,
  }) {
    return Mantenimiento(
      id: id ?? this.id,
      equipoId: equipoId ?? this.equipoId,
      descripcion: descripcion ?? this.descripcion,
      prioridad: prioridad ?? this.prioridad,
      tipo: tipo ?? this.tipo,
      estado: estado ?? this.estado,
      fallas: fallas ?? this.fallas,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
      fechaModificacion: fechaModificacion ?? this.fechaModificacion,
      inspectorId: inspectorId ?? this.inspectorId,
      fotoInicialUrl: fotoInicialUrl ?? this.fotoInicialUrl,
      fotoFinalUrl: fotoFinalUrl ?? this.fotoFinalUrl,
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "equipoId": equipoId,
    "descripcion": descripcion,
    "prioridad": prioridad,
    "tipo": tipo,
    "estado": estado,
    "fallas": List<dynamic>.from(fallas.map((x) => x)),
    "inspectorId": inspectorId,
    "fotoInicialUrl": fotoInicialUrl,
    "fotoFinalUrl": fotoFinalUrl,
  };

  Map<String, dynamic> toJsonCreate() => {
    "equipoId": equipoId,
    "descripcion": descripcion,
    "prioridad": prioridad,
    "tipo": tipo,
    "estado": estado,
    "fallas": List<dynamic>.from(fallas.map((x) => x)),
    "inspectorId": inspectorId,
    "fotoInicialUrl": fotoInicialUrl,
  };

  Map<String, dynamic> toJsonUpdate() => {
    "estado": estado,
    "fotoFinalUrl": fotoFinalUrl,
  };

  @override
  List<Object?> get props => [
    id,
    equipoId,
    descripcion,
    prioridad,
    tipo,
    estado,
    fechaCreacion,
    fechaModificacion,
    inspectorId,
    fotoInicialUrl,
    fotoFinalUrl,
  ];
}
