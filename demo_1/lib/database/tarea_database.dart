import 'dart:convert';

import 'package:demo_1/models/tarea.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';

class TareaDatabase {
  //Instance singleton de la base de datos
  static final TareaDatabase instance = TareaDatabase._init();
  //Atributo para la base de datos
  static Database? _database;

  TareaDatabase._init();

  //Propiedad para obtener la base de datos
  Future<Database> get database async {
    if (_database != null) return _database!;

    //Inicializa la base de datos con el nombre tareas.db
    _database = await _initDB('tareas.db');
    return _database!;
  }

  //Creación asincrónica de la base de datos
  Future<Database> _initDB(String filePath) async {
    //Obtiene la ruta donde se almacenará la base de datos
    final dbPath = await getDatabasesPath();
    //Combina la ruta con el nombre del archivo
    final path = '$dbPath/$filePath';

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  //Método para crear la base de datos
  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const boolType = 'BOOLEAN NOT NULL';

    //Ejecuta el comando SQL para crear la tabla tareas
    await db.execute('''
    CREATE TABLE tareas (
      id $idType,
      titulo $textType,
      descripcion $textType,
      realizada $boolType
    )
    ''');
  }

  // Operaciones Insert, Update, Delete y Query se implementarían aquí
  Future<List<Tarea>> obtenerTareas() async {
    final db = await instance.database;

    final result = await db.query('tareas');

    return result.map((json) => Tarea.fromJson(json)).toList();
  }

  Future<int> insertarTarea(Tarea tarea) async {
    final db = await instance.database;

    return await db.insert('tareas', {
      'titulo': tarea.titulo,
      'descripcion': tarea.descripcion,
      'realizada': 0,
    });
  }

  Future<int> actualizarTarea(Tarea tarea) async {
    final db = await instance.database;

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
    final db = await instance.database;

    return await db.delete('tareas', where: 'id = ?', whereArgs: [id]);
  }

  // Operaciones particulares de Trifasic

  Future<void> cargarTareasPredeterminadas() async {
    final db = await instance.database;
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
    final db = await instance.database;
    // Elimina todas las tareas de la tabla
    await db.delete('tareas');
  }
}
