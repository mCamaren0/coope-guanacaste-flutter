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
}
