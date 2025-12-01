import 'dart:io';

import 'package:demo_1/core/constants.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:equatable/equatable.dart';

// Estado del formulario de mantenimiento
class MantenimientoFormState extends Equatable {
  final bool isSubmitting;
  final bool? isLoading;
  final bool? isSuccess;
  final String? errorMessage;

  final List<Equipo> equipos;
  final Equipo? equipoSeleccionado;
  final File? imagenInicial;

  final Prioridades? prioridad;
  final String? descripcion;
  final String? tipo;
  final List<String>? fallas;

  const MantenimientoFormState({
    this.isSubmitting = false,
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
    this.equipos = const [],
    this.equipoSeleccionado,
    this.imagenInicial,
    this.prioridad = Prioridades.alta,
    this.descripcion,
    this.tipo,
    this.fallas = const [],
  });

  // Método copyWith para crear una nueva instancia del Estado con valores modificados
  MantenimientoFormState copyWith({
    bool? isSubmitting,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,

    List<Equipo>? equipos, // Lista de equipos de la empresa
    Equipo? equipoSeleccionado, // Equipo seleccionado en el formulario
    File? imagenInicial,

    Prioridades? prioridad,
    String? descripcion,
    String? tipo,
    List<String>? fallas,
  }) {
    return MantenimientoFormState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: errorMessage ?? this.errorMessage,
      equipos: equipos ?? this.equipos,
      equipoSeleccionado: equipoSeleccionado ?? this.equipoSeleccionado,
      imagenInicial: imagenInicial ?? this.imagenInicial,
      prioridad: prioridad ?? this.prioridad,
      descripcion: descripcion ?? this.descripcion,
      tipo: tipo ?? this.tipo,
      fallas: fallas ?? this.fallas,
    );
  }

  @override
  List<Object?> get props => [
    isSubmitting,
    isLoading,
    isSuccess,
    errorMessage,
    equipos,
    equipoSeleccionado,
    imagenInicial,
    prioridad,
    descripcion,
    tipo,
    fallas,
  ];
}
