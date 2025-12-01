import 'package:equatable/equatable.dart';

class Tarea extends Equatable {
  final int? id;
  final String titulo;
  final String descripcion;
  final int realizada;

  const Tarea({
    this.id,
    required this.titulo,
    required this.descripcion,
    required this.realizada,
  });

  Tarea copyWith({
    int? id,
    String? titulo,
    String? descripcion,
    int? realizada,
  }) {
    return Tarea(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      realizada: realizada ?? this.realizada,
    );
  }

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
