import 'package:equatable/equatable.dart';

class Tarea extends Equatable {
  final int? id;
  final String titulo;
  final String descripcion;
  final bool realizada;

  const Tarea({
    this.id,
    required this.titulo,
    required this.descripcion,
    this.realizada = false,
  });

  factory Tarea.fromJson(Map<String, dynamic> json) => Tarea(
    id: json["id"],
    titulo: json["titulo"],
    descripcion: json["descripcion"],
    realizada: json["realizada"],
  );

  @override
  List<Object?> get props => [id, titulo, descripcion, realizada];
}
