import 'dart:io';

import 'package:demo_1/shared/models/equipo.dart';
import 'package:equatable/equatable.dart';
import 'package:demo_1/shared/models/mantenimiento.dart';

class MantenimientoGetState extends Equatable {
  final bool isLoading;
  final bool isSubmitting;
  final bool isSuccess;
  final bool isFinished;
  final String? errorMessage;
  final String? id;
  final Mantenimiento? mantenimiento;
  final List<Equipo> equipos;
  final Equipo? equipoSeleccionado;

  // Propiedades a actualizar
  final String estado;
  final String fotoFinalUrl;

  final File? imagenFinal;

  const MantenimientoGetState({
    this.id,
    this.isLoading = false,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.isFinished = false,
    this.errorMessage,
    this.mantenimiento,
    this.estado = '',
    this.fotoFinalUrl = '',
    this.imagenFinal,
    this.equipos = const [],
    this.equipoSeleccionado,
  });

  MantenimientoGetState copyWith({
    String? id,
    bool? isLoading,
    bool? isSubmitting,
    bool? isSuccess,
    bool? isFinished,
    String? errorMessage,
    Mantenimiento? mantenimiento,
    String? estado,
    String? fotoFinalUrl,
    File? imagenFinal,
    List<Equipo>? equipos,
    Equipo? equipoSeleccionado,
  }) {
    return MantenimientoGetState(
      id: id ?? this.id,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      isFinished: isFinished ?? this.isFinished,
      errorMessage: errorMessage ?? this.errorMessage,
      mantenimiento: mantenimiento ?? this.mantenimiento,
      estado: estado ?? this.estado,
      fotoFinalUrl: fotoFinalUrl ?? this.fotoFinalUrl,
      imagenFinal: imagenFinal ?? this.imagenFinal,
      equipos: equipos ?? this.equipos,
      equipoSeleccionado: equipoSeleccionado ?? this.equipoSeleccionado,
    );
  }

  @override
  List<Object?> get props => [
    id,
    isLoading,
    isSubmitting,
    isSuccess,
    isFinished,
    errorMessage,
    mantenimiento,
    estado,
    fotoFinalUrl,
    imagenFinal,
    equipos,
    equipoSeleccionado,
  ];
}
