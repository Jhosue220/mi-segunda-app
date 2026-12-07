import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  // Obtener la base de datos
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  // Inicializar la base de datos
  Future<Database> initDatabase() async {
    String pathDB = join(await getDatabasesPath(), 'estudiantes.db');

    return await openDatabase(
      pathDB,
      version: 1,
      onCreate: _crearTablas,
    );
  }

  // Crear tabla estudiantes
  Future<void> _crearTablas(Database db, int version) async {
    await db.execute('''
      CREATE TABLE estudiantes (
        codigo INTEGER PRIMARY KEY,
        apellido TEXT,
        nombre TEXT,
        edad INTEGER,
        carrera TEXT,
        numerodetelefono TEXT
      )
    ''');
  }
}
