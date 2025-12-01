import 'package:demo_1/shared/models/tarea.dart';
import 'package:demo_1/features/04_provider_database_sqflite/datasource/tarea_datasource.dart';
import 'package:flutter/material.dart';

class TareaProvider extends ChangeNotifier {
  // Atributo de la instancia del servicio
  final service = TareaDatasource();

  TareaProvider() {
    cargarTareas(); // Carga las tareas al inicializar el proveedor
  }

  // Lista de tareas
  List<Tarea> _tareas = [];
  List<Tarea> get tareas => _tareas;

  // Lista de tareas filtradas por un criterio de búsqueda
  List<Tarea> _tareasFiltradas = [];
  List<Tarea> get tareasFiltradas => _tareasFiltradas;

  // Método para cargar las tareas desde la base de datos
  Future<void> cargarTareas() async {
    _tareas = await service.obtenerTareas();
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para agregar una nueva tarea
  Future<void> agregarTarea(String titulo, String descripcion) async {
    final nuevaTarea = Tarea.fromEmpty(titulo, descripcion);
    final id = await service.insertarTarea(nuevaTarea);
    _tareas.add(
      Tarea(id: id, titulo: titulo, descripcion: descripcion, realizada: 0),
    );
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para actualizar una tarea existente
  Future<void> actualizarTarea(Tarea tarea) async {
    await service.actualizarTarea(tarea);
    // Actualiza la tarea en la lista local
    final index = _tareas.indexWhere((t) => t.id == tarea.id);
    final indexFiltrado = _tareasFiltradas.indexWhere((t) => t.id == tarea.id);
    if (index != -1) {
      _tareas[index] = tarea;
    }
    if (indexFiltrado != -1) {
      _tareasFiltradas[indexFiltrado] = tarea;
    }
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para eliminar una tarea
  Future<void> eliminarTarea(int id) async {
    await service.eliminarTarea(id);
    _tareas.removeWhere((tarea) => tarea.id == id);
    if (_tareasFiltradas.isNotEmpty) {
      _tareasFiltradas.removeWhere((tarea) => tarea.id == id);
    }
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para cargar tareas predeterminadas si la base de datos está vacía
  Future<void> cargarTareasPredeterminadas() async {
    await service.cargarTareasPredeterminadas();
    await cargarTareas(); // Recarga las tareas después de insertar las predeterminadas
  }

  // Método para limpiar todas las tareas
  Future<void> limpiarTareas() async {
    await service.eliminarTareas();
    cargarTareas(); // Recarga las tareas después de eliminar todas
  }

  // Método para filtrar tareas por un criterio de búsqueda
  Future<void> filtrarTareas(String criterio) async {
    _tareasFiltradas = await service.filtrarTareas(criterio);
    notifyListeners(); // Notifica a los oyentes que las tareas filtradas han cambiado
  }
}
