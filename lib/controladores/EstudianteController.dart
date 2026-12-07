
import 'package:flutter/material.dart';

import '../models/ModeloEstudiante.dart';
import '../repositorio/EstudianteRepositorio.dart';

class EstudianteController extends ChangeNotifier {

  final _repository = EstudianteRepositorio();

  List<Estudiante> estudiantes = [];
  bool cargando = false;

  // Listar estudiantes
  Future<void> listarEstudiantes() async {
    cargando = true;
    notifyListeners();

    try {
      estudiantes = await _repository.listarEstudiantes();
    } catch (e) {
      print('Error al listar estudiantes: $e');
    }

    cargando = false;
    notifyListeners();
  }

  // Buscar estudiante
  Future<Estudiante?> buscarEstudiante(int codigo) async {
    try {
      return await _repository.buscarEstudiante(codigo);
    } catch (e) {
      print('Error al buscar estudiante: $e');
      return null;
    }
  }

  // Insertar estudiante
  Future<bool> insertarEstudiante(Estudiante estudiante) async {
    try {
      await _repository.registrarEstudiante(estudiante);

      await listarEstudiantes();

      return true;
    } catch (e) {
      print('Error al insertar estudiante: $e');
      return false;
    }
  }

  // Actualizar estudiante
  Future<bool> actualizarEstudiante(Estudiante estudiante) async {
    try {
      int resultado =
          await _repository.actualizarEstudiante(estudiante);

      if (resultado > 0) {
        await listarEstudiantes();
        return true;
      }

      return false;
    } catch (e) {
      print('Error al actualizar estudiante: $e');
      return false;
    }
  }

  // Eliminar estudiante
  Future<bool> eliminarEstudiante(int codigo) async {
    try {
      int resultado =
          await _repository.eliminarEstudiante(codigo);

      if (resultado > 0) {
        await listarEstudiantes();
        return true;
      }

      return false;
    } catch (e) {
      print('Error al eliminar estudiante: $e');
      return false;
    }
  }
}
