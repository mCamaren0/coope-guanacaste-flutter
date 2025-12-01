import 'package:demo_1/features/05_bloc_provider/bloc/tarea_event.dart';
import 'package:demo_1/features/05_bloc_provider/bloc/tarea_state.dart';
import 'package:demo_1/shared/models/tarea.dart';
import 'package:demo_1/features/04_provider_database_sqflite/datasource/tarea_datasource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TareaBloc extends Bloc<TareaEvent, TareaState> {
  final service = TareaDatasource();

  TareaBloc() : super(TareaInit()) {
    on<TareaCrearRegistro>(_onTareaCrearRegistro);
  }

  // El propósito es la emisión de estados según los eventos recibidos
  // mientras se realiza la creación del registro de una tarea
  Future<void> _onTareaCrearRegistro(
    TareaCrearRegistro event,
    Emitter<TareaState> emit,
  ) async {
    try {
      // Indica que se está creando el registro
      emit(TareaLoading());
      await Future.delayed(Duration(seconds: 2)); // Simula una espera
      final nuevaTarea = Tarea(
        titulo: event.titulo,
        descripcion: event.descripcion,
        realizada: 0,
      );
      await service.insertarTarea(nuevaTarea);
      // Indica que el registro ha sido creado
      emit(TareaCreated());
    } catch (ex) {
      emit(TareaError('Error al crear la tarea: ${ex.toString()}'));
    }
  }
}
