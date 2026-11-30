import 'package:shared_preferences/shared_preferences.dart';

class DatosPersonalesController {
  static const List<String> carrerasDisponibles = [
    'Desarrollo de Sistemas de Información',
    'Enfermería Técnica',
    'Producción Agropecuaria',
    'Construcción Civil',
    'Contabilidad',
  ];

  Future<String> cargarNombre() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('nombre') ?? '';
  }

  Future<void> guardarNombre(String nombre) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nombre', nombre);
  }

  Future<int?> cargarEdad() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('edad');
  }

  Future<void> guardarEdad(int? edad) async {
    final prefs = await SharedPreferences.getInstance();
    if (edad == null) {
      await prefs.remove('edad');
    } else {
      await prefs.setInt('edad', edad);
    }
  }

  Future<String?> cargarCarrera() async {
    final prefs = await SharedPreferences.getInstance();
    final carrera = prefs.getString('carrera');
    if (carrera != null && carrerasDisponibles.contains(carrera)) {
      return carrera;
    }
    return null;
  }

  Future<void> guardarCarrera(String? carrera) async {
    final prefs = await SharedPreferences.getInstance();
    if (carrera == null || carrera.isEmpty) {
      await prefs.remove('carrera');
    } else {
      await prefs.setString('carrera', carrera);
    }
  }

  Future<bool> cargarModoOscuro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('modo_oscuro') ?? false;
  }

  Future<void> guardarModoOscuro(bool activado) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('modo_oscuro', activado);
  }

  Future<void> eliminarDatosPersonales() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('nombre');
    await prefs.remove('edad');
    await prefs.remove('carrera');
  }
}