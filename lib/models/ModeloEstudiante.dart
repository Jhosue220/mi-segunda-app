
class Estudiante {
  final int codigo;
  final String apellido;
  final String nombre;
  final int edad;
  final String carrera;
  final String numerodetelefono;

  Estudiante({
    required this.codigo,
    required this.apellido,
    required this.nombre,
    required this.edad,
    required this.carrera,
    required this.numerodetelefono,
  });

  // Convertir objeto a Map
  Map<String, dynamic> toMap() {
    return {
      'codigo': codigo,
      'apellido': apellido,
      'nombre': nombre,
      'edad': edad,
      'carrera': carrera,
      'numerodetelefono': numerodetelefono,
    };
  }

  // Convertir Map a objeto
  factory Estudiante.fromMap(Map<String, dynamic> map) {
    return Estudiante(
      codigo: map['codigo'],
      apellido: map['apellido'],
      nombre: map['nombre'],
      edad: map['edad'],
      carrera: map['carrera'],
      numerodetelefono: map['numerodetelefono'],
    );
  }
}
