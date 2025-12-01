import 'dart:convert';

import 'package:demo_1/features/04_provider_database_sqflite/config/tarea_database.dart';
import 'package:demo_1/shared/models/tarea.dart';
import 'package:flutter/services.dart';

class TareaDatasource {
  //Instancia singleton de la base de datos
  final TareaDatabase persistence = TareaDatabase.instance;

  // Operaciones Insert, Update, Delete y Query se implementarían aquí
  Future<List<Tarea>> obtenerTareas() async {
    final db = await persistence.database;

    final result = await db.query('tareas');

    return result.map((json) => Tarea.fromJson(json)).toList();
  }

  Future<int> insertarTarea(Tarea tarea) async {
    final db = await persistence.database;

    return await db.insert('tareas', {
      'titulo': tarea.titulo,
      'descripcion': tarea.descripcion,
      'realizada': 0,
    });
  }

  Future<int> actualizarTarea(Tarea tarea) async {
    final db = await persistence.database;

    return await db.update(
      'tareas',
      {
        'titulo': tarea.titulo,
        'descripcion': tarea.descripcion,
        'realizada': tarea.realizada,
      },
      where: 'id = ?',
      whereArgs: [tarea.id],
    );
  }

  Future<int> eliminarTarea(int id) async {
    final db = await persistence.database;

    return await db.delete('tareas', where: 'id = ?', whereArgs: [id]);
  }

  // Operaciones particulares de Trifasic

  Future<void> cargarTareasPredeterminadas() async {
    final db = await persistence.database;
    final existe = await db.query("tareas");
    if (existe.isEmpty) {
      final String predeterminadas = await rootBundle.loadString(
        "assets/data/tareas.json",
      );
      final data = json.decode(predeterminadas) as List;
      final tareas = data
          .map((e) => Tarea.fromEmpty(e["titulo"], e["descripcion"]))
          .toList();

      // Inserta las tareas predeterminadas en la base de datos
      for (var tarea in tareas) {
        await insertarTarea(tarea);
      }
    }
  }

  Future<void> eliminarTareas() async {
    final db = await persistence.database;
    // Elimina todas las tareas de la tabla
    await db.delete('tareas');
  }

  Future<List<Tarea>> filtrarTareas(String criterio) async {
    final db = await persistence.database;

    final result = await db.query(
      'tareas',
      where: 'titulo LIKE ? OR descripcion LIKE ?',
      whereArgs: ['%$criterio%', '%$criterio%'],
    );

    return result.map((json) => Tarea.fromJson(json)).toList();
  }
}
