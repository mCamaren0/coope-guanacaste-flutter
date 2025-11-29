import 'package:demo_1/bloc/mantenimiento/get/mantenimiento_get_state.dart';
import 'package:demo_1/repository/mantenimiento_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MantenimientoGetCubit extends Cubit<MantenimientoGetState> {
  final MantenimientoRepository repository;

  MantenimientoGetCubit({required this.repository})
    : super(const MantenimientoGetState());

  Future<void> fetchMantenimientoById(String id) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    await Future.delayed(const Duration(seconds: 3));
    try {
      final mantenimiento = await repository.obtener(id);
      if (mantenimiento == null) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: "Contenido no encontrado",
          ),
        );
      }
      emit(state.copyWith(isLoading: false, mantenimiento: mantenimiento));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
