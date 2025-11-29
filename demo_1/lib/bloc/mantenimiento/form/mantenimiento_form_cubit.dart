// Gestionar la lógica del formulario UI de mantenimiento
import 'dart:io';

import 'package:demo_1/bloc/mantenimiento/form/mantenimiento_form_state.dart';
import 'package:demo_1/core/constants.dart';
import 'package:demo_1/models/equipo.dart';
import 'package:demo_1/models/mantenimiento.dart';
import 'package:demo_1/repository/mantenimiento_repository.dart';
import 'package:demo_1/services/equipo_service.dart';
import 'package:demo_1/services/imagen_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

// Librerías para la gestión del Estado en Flutter
// Bloc + Cubit + Provider
// Riverpood
// GetX

class MantenimientoFormCubit extends Cubit<MantenimientoFormState> {
  // Instancia del repositorio de mantenimiento
  final MantenimientoRepository repository;
  final EquipoService equipoService;
  final ImagenService imagenService;

  // Constructor que inicializa el estado inicial del formulario
  MantenimientoFormCubit(
    this.repository,
    this.equipoService,
    this.imagenService,
  ) : super(MantenimientoFormState()) {
    loadEquipos();
  }

  bool get isFormValid {
    if (state.imagenInicial == null) {
      return false;
    }

    return state.equipoSeleccionado != null &&
        (state.descripcion != null && state.descripcion!.isNotEmpty) &&
        (state.tipo != null && state.tipo!.isNotEmpty);
  }

  // Método para crear un nuevo mantenimiento
  Future<void> submit() async {
    if (!isFormValid) {
      emit(state.copyWith(errorMessage: 'Formulario no válido'));
      return;
    }

    try {
      // Indica que se está enviando el formulario
      emit(state.copyWith(isSubmitting: true, errorMessage: null));

      // El operador ? asegura que si equipoSeleccionado es nulo, se asigna una cadena vacía
      // El operador ?? asigna '' si el valor a la izquierda es nulo
      final equipoId = state.equipoSeleccionado?.id ?? '';

      // Subir la imagen y obtener la URL
      String? imageUrl = await imagenService.uploadImage(
        file: state.imagenInicial!,
        path:
            'mantenimientos/$equipoId-${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      final mantenimiento = Mantenimiento(
        descripcion: state.descripcion ?? '',
        equipoId: equipoId,
        prioridad: state.prioridad?.name ?? 'Alta',
        tipo: state.tipo ?? 'Correctivo',
        estado: 'Pendiente',
        fallas: state.fallas ?? [],
        inspectorId: 'mcamareno',
        fotoInicialUrl: imageUrl,
      );

      await repository.crear(mantenimiento);
      // Indica que el envío ha finalizado*/
      emit(state.copyWith(isSubmitting: false, isSuccess: true));
    } catch (e) {
      // En caso de error, actualiza el estado con el mensaje de error
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
    }
  }

  Future<void> loadEquipos() async {
    try {
      emit(state.copyWith(isLoading: true));
      await Future.delayed(Duration(seconds: 5));
      final equipos = await equipoService.loadEquipos();
      emit(state.copyWith(equipos: equipos, isLoading: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: source == ImageSource.camera
          ? ImageSource.camera
          : ImageSource.gallery,
    );

    if (pickedFile != null) {
      emit(state.copyWith(imagenInicial: File(pickedFile.path)));
    }
  }

  // Método para establecer el equipo seleccionado
  void setEquipo(Equipo? equipo) {
    emit(state.copyWith(equipoSeleccionado: equipo));
  }

  void setDescripcion(String descripcion) {
    emit(state.copyWith(descripcion: descripcion));
  }

  void setPrioridad(Prioridades prioridad) {
    emit(state.copyWith(prioridad: prioridad));
  }

  void setTipo(String tipo) {
    emit(state.copyWith(tipo: tipo));
  }

  void toggleFalla(String falla) {
    final fallasActuales = List<String>.from(state.fallas ?? []);
    if (fallasActuales.contains(falla)) {
      fallasActuales.remove(falla);
    } else {
      fallasActuales.add(falla);
    }
    emit(state.copyWith(fallas: fallasActuales));
  }

  bool isFallaSelected(String falla) {
    return state.fallas?.contains(falla) ?? false;
  }
}
