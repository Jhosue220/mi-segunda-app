
import '../database/DatabaseHelper.dart';
import '../models/ModeloEstudiante.dart';

class EstudianteRepositorio {

  final _database = DatabaseHelper.instance;

  // Registrar estudiante
  Future<int> registrarEstudiante(Estudiante estudiante) async {
    final db = await _database.database;

    return await db.insert(
      'estudiantes',
      estudiante.toMap(),
    );
  }

  // Listar estudiantes
  Future<List<Estudiante>> listarEstudiantes() async {
    final db = await _database.database;

    final List<Map<String, dynamic>> resultado =
        await db.query('estudiantes');

    return resultado.map((map) => Estudiante.fromMap(map)).toList();
  }

  // Buscar estudiante por código
  Future<Estudiante?> buscarEstudiante(int codigo) async {
    final db = await _database.database;

    final resultado = await db.query(
      'estudiantes',
      where: 'codigo = ?',
      whereArgs: [codigo],
    );

    if (resultado.isNotEmpty) {
      return Estudiante.fromMap(resultado.first);
    }

    return null;
  }

  // Actualizar estudiante
  Future<int> actualizarEstudiante(Estudiante estudiante) async {
    final db = await _database.database;

    return await db.update(
      'estudiantes',
      estudiante.toMap(),
      where: 'codigo = ?',
      whereArgs: [estudiante.codigo],
    );
  }

  // Eliminar estudiante
  Future<int> eliminarEstudiante(int codigo) async {
    final db = await _database.database;

    return await db.delete(
      'estudiantes',
      where: 'codigo = ?',
      whereArgs: [codigo],
    );
  }
}
