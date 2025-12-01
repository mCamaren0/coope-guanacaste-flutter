// Gestionar la lógica del formulario UI de mantenimiento
import 'dart:io';

import 'package:demo_1/features/06_bloc_cubit_api/bloc/form/mantenimiento_form_state.dart';
import 'package:demo_1/core/constants.dart';
import 'package:demo_1/features/06_bloc_cubit_api/repository/i_api_repository.dart';
import 'package:demo_1/features/08_bloc_cubit_auth/datasource/i_auth_local_datasource.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/models/mantenimiento.dart';
import 'package:demo_1/features/01_assets_future_builder/datasource/equipo_datasource.dart';
import 'package:demo_1/shared/services/imagen_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

// Librerías para la gestión del Estado en Flutter
// Bloc + Cubit + Provider
// Riverpood
// GetX

class MantenimientoFormCubit extends Cubit<MantenimientoFormState> {
  // Instancia del repositorio de mantenimiento
  final IApiRepository repository;
  final EquipoDatasource equipoDatasource;
  final ImagenService imagenService;
  //08_bloc_cubit_auth
  final IAuthLocalDataSource authLocalDataSource;

  // Constructor que inicializa el estado inicial del formulario
  MantenimientoFormCubit(
    this.repository,
    this.equipoDatasource,
    this.imagenService,
    this.authLocalDataSource,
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
            '$collectionPath/$equipoId-${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      // Definir el inspectorId usando el AuthLocalDataSource
      // 08_bloc_cubit_auth
      final inspectorId = await authLocalDataSource.obtenerInspector();

      final mantenimiento = Mantenimiento(
        descripcion: state.descripcion ?? '',
        equipoId: equipoId,
        prioridad: state.prioridad?.name ?? 'Alta',
        tipo: state.tipo ?? 'Correctivo',
        estado: 'Pendiente',
        fallas: state.fallas ?? [],
        //08_bloc_cubit_auth
        inspectorId: inspectorId ?? 'trifasic',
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
      await Future.delayed(Duration(seconds: 2));
      final equipos = await equipoDatasource.loadEquipos();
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
