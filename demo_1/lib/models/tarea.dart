import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class Tarea extends Equatable {
  final int? id;
  final String titulo;
  final String descripcion;
  int realizada;

  Tarea({
    this.id,
    required this.titulo,
    required this.descripcion,
    required this.realizada,
  });

  factory Tarea.fromJson(Map<String, dynamic> json) => Tarea(
    id: json["id"],
    titulo: json["titulo"],
    descripcion: json["descripcion"],
    realizada: json["realizada"],
  );

  factory Tarea.fromEmpty(String titulo, String descripcion) =>
      Tarea(titulo: titulo, descripcion: descripcion, realizada: 0);

  @override
  List<Object?> get props => [id, titulo, descripcion, realizada];
}
