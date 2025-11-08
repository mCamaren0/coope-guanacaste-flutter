import 'package:demo_1/database/tarea_database.dart';
import 'package:demo_1/models/tarea.dart';
import 'package:flutter/material.dart';

class TareaProvider extends ChangeNotifier {
  // Atributo de la instancia de la base de datos
  final _db = TareaDatabase.instance;

  TareaProvider() {
    cargarTareas(); // Carga las tareas al inicializar el proveedor
  }

  // Lista de tareas
  List<Tarea> _tareas = [];
  List<Tarea> get tareas => _tareas;

  // Método para cargar las tareas desde la base de datos
  Future<void> cargarTareas() async {
    _tareas = await _db.obtenerTareas();
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para agregar una nueva tarea
  Future<void> agregarTarea(String titulo, String descripcion) async {
    final nuevaTarea = Tarea.fromEmpty(titulo, descripcion);
    final id = await _db.insertarTarea(nuevaTarea);
    _tareas.add(
      Tarea(id: id, titulo: titulo, descripcion: descripcion, realizada: 0),
    );
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para actualizar una tarea existente
  Future<void> actualizarTarea(Tarea tarea) async {
    await _db.actualizarTarea(tarea);
    // Actualiza la tarea en la lista local
    final index = _tareas.indexWhere((t) => t.id == tarea.id);
    if (index != -1) {
      _tareas[index] = tarea;
      notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
    }
  }

  // Método para eliminar una tarea
  Future<void> eliminarTarea(int id) async {
    await _db.eliminarTarea(id);
    _tareas.removeWhere((tarea) => tarea.id == id);
    notifyListeners(); // Notifica a los oyentes que las tareas han cambiado
  }

  // Método para cargar tareas predeterminadas si la base de datos está vacía
  Future<void> cargarTareasPredeterminadas() async {
    await _db.cargarTareasPredeterminadas();
    await cargarTareas(); // Recarga las tareas después de insertar las predeterminadas
  }

  // Método para limpiar todas las tareas
  Future<void> limpiarTareas() async {
    await _db.eliminarTareas();
    cargarTareas(); // Recarga las tareas después de eliminar todas
  }
}
