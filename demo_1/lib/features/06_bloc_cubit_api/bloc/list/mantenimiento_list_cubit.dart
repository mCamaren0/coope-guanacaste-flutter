import 'package:demo_1/features/06_bloc_cubit_api/bloc/list/mantenimiento_list_state.dart';
import 'package:demo_1/features/06_bloc_cubit_api/repository/i_api_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MantenimientoListCubit extends Cubit<MantenimientoListState> {
  final IApiRepository repository;

  MantenimientoListCubit({required this.repository})
    : super(MantenimientoListState()) {
    loadMantenimientos();
  }

  Future<void> loadMantenimientos() async {
    try {
      emit(state.copyWith(isLoading: true));
      final mantenimientos = await repository.listar();
      emit(state.copyWith(mantenimientos: mantenimientos, isLoading: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }
}
