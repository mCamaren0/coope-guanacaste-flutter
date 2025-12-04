import 'dart:io';

import 'package:demo_1/core/constants.dart';
import 'package:demo_1/features/01_assets_future_builder/datasource/equipo_datasource.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/bloc/form/mantenimiento_get_state.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/use_cases/uc_get_mantemiento.dart';
import 'package:demo_1/features/07_bloc_cubit_firestore/use_cases/uc_update_mantenimiento.dart';
import 'package:demo_1/shared/models/equipo.dart';
import 'package:demo_1/shared/services/imagen_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class MantenimientoGetCubit extends Cubit<MantenimientoGetState> {
  final UCGetMantenimiento ucGetMantenimiento;
  final UCUpdateMantenimiento ucUpdateMantenimiento;
  final EquipoDatasource equipoService;
  final ImagenService imagenService;

  MantenimientoGetCubit({
    required this.ucGetMantenimiento,
    required this.ucUpdateMantenimiento,
    required this.equipoService,
    required this.imagenService,
  }) : super(const MantenimientoGetState()) {
    loadEquipos();
  }

  Future<void> fetchMantenimientoById(String id) async {
    emit(state.copyWith(id: id, isLoading: true, errorMessage: null));
    try {
      final mantenimiento = await ucGetMantenimiento.call(id);
      if (mantenimiento == null) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: "Contenido no encontrado",
          ),
        );
      }

      Equipo? selected;

      if (state.equipos.isNotEmpty && mantenimiento != null) {
        selected = state.equipos.firstWhere(
          (e) => e.id == mantenimiento.equipoId,
          orElse: () => Equipo.empty(),
        );
      }

      emit(
        state.copyWith(
          mantenimiento: mantenimiento,
          estado: mantenimiento?.estado ?? '',
          equipoSeleccionado: selected,
          isLoading: false,
          isFinished: mantenimiento?.estado == kEstados.last,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> loadEquipos() async {
    try {
      emit(state.copyWith(isLoading: true));
      await Future.delayed(Duration(seconds: 2));
      final equipos = await equipoService.loadEquipos();
      emit(state.copyWith(equipos: equipos));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  bool get isFormValid {
    // Validar que el estado no sea el último (Completado) sin una imagen final
    if (state.estado == kEstados.last && state.imagenFinal == null) {
      return false;
    }
    return true;
  }

  // Método para crear un nuevo mantenimiento
  Future<void> submit() async {
    try {
      if (!isFormValid) {
        emit(state.copyWith(errorMessage: 'Formulario no válido'));
        return;
      }

      // Indica que se está enviando el formulario
      emit(state.copyWith(isSubmitting: true, errorMessage: null));

      // Equipo Id
      final equipoId = state.mantenimiento?.equipoId ?? '';

      // Subir la imagen y obtener la URL
      String? imageUrl;

      if (state.imagenFinal != null) {
        imageUrl = await imagenService.uploadImage(
          file: state.imagenFinal!,
          path:
              '$collectionPath/$equipoId-${DateTime.now().millisecondsSinceEpoch}-final.jpg',
        );
      }

      // Actualizar el mantenimiento con el nuevo estado
      //y la URL de la imagen final si existe
      final mantenimiento = imageUrl != null
          ? state.mantenimiento!.copyWith(
              estado: state.estado,
              fotoFinalUrl: imageUrl,
            )
          : state.mantenimiento!.copyWith(estado: state.estado);

      await ucUpdateMantenimiento.call(state.id!, mantenimiento);
      // Indica que el envío ha finalizado*/
      emit(state.copyWith(isSubmitting: false, isSuccess: true));
    } catch (e) {
      // En caso de error, actualiza el estado con el mensaje de error
      emit(state.copyWith(isSubmitting: false, errorMessage: e.toString()));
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
      emit(state.copyWith(imagenFinal: File(pickedFile.path)));
    }
  }

  // Método para establecer el equipo seleccionado
  void setEstado(String estado) {
    emit(state.copyWith(estado: estado));
  }

  void reset() {
    emit(MantenimientoGetState(equipos: state.equipos));
  }
}
