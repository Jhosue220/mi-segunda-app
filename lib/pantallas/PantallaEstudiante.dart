
import 'package:flutter/material.dart';
import '../controladores/EstudianteController.dart';
import '../models/ModeloEstudiante.dart';

class PantallaEstudiante extends StatefulWidget {
  const PantallaEstudiante({super.key});

  @override
  State<PantallaEstudiante> createState() =>
      _PantallaEstudianteState();
}

class _PantallaEstudianteState extends State<PantallaEstudiante> {

  final controller = EstudianteController();

  final codigo = TextEditingController();
  final apellido = TextEditingController();
  final nombre = TextEditingController();
  final edad = TextEditingController();
  final carrera = TextEditingController();
  final telefono = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.listarEstudiantes();
    controller.addListener(_actualizar);
  }

  void _actualizar() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    controller.removeListener(_actualizar);
    controller.dispose();

    codigo.dispose();
    apellido.dispose();
    nombre.dispose();
    edad.dispose();
    carrera.dispose();
    telefono.dispose();

    super.dispose();
  }

  // Limpiar campos
  void limpiarCampos() {
    codigo.clear();
    apellido.clear();
    nombre.clear();
    edad.clear();
    carrera.clear();
    telefono.clear();
  }

  // Registrar o actualizar
  Future<void> guardarEstudiante() async {

    if (codigo.text.isEmpty ||
        apellido.text.isEmpty ||
        nombre.text.isEmpty ||
        edad.text.isEmpty ||
        carrera.text.isEmpty ||
        telefono.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos los campos'),
        ),
      );

      return;
    }

    final estudiante = Estudiante(
      codigo: int.parse(codigo.text),
      apellido: apellido.text,
      nombre: nombre.text,
      edad: int.parse(edad.text),
      carrera: carrera.text,
      numerodetelefono: telefono.text,
    );

    bool resultado = await controller.insertarEstudiante(estudiante);

    if (resultado && mounted) {
      limpiarCampos();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estudiante registrado correctamente'),
        ),
      );
    }
  }

  // Buscar estudiante
  Future<void> buscarEstudiante() async {

    if (codigo.text.isEmpty) return;

    final estudiante = await controller.buscarEstudiante(
      int.parse(codigo.text),
    );

    if (estudiante != null && mounted) {

      apellido.text = estudiante.apellido;
      nombre.text = estudiante.nombre;
      edad.text = estudiante.edad.toString();
      carrera.text = estudiante.carrera;
      telefono.text = estudiante.numerodetelefono;

    } else if (mounted) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estudiante no encontrado'),
        ),
      );
    }
  }

  // Actualizar estudiante
  Future<void> actualizarEstudiante() async {

    if (codigo.text.isEmpty ||
        apellido.text.isEmpty ||
        nombre.text.isEmpty ||
        edad.text.isEmpty ||
        carrera.text.isEmpty ||
        telefono.text.isEmpty) {
      return;
    }

    final estudiante = Estudiante(
      codigo: int.parse(codigo.text),
      apellido: apellido.text,
      nombre: nombre.text,
      edad: int.parse(edad.text),
      carrera: carrera.text,
      numerodetelefono: telefono.text,
    );

    bool resultado =
        await controller.actualizarEstudiante(estudiante);

    if (resultado && mounted) {
      limpiarCampos();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estudiante actualizado correctamente'),
        ),
      );
    }
  }

  // Eliminar estudiante
  Future<void> eliminarEstudiante(int codigoEstudiante) async {

    bool confirmar = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar estudiante'),
        content: const Text(
          '¿Está seguro de eliminar este estudiante?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    ) ?? false;

    if (!confirmar) return;

    bool resultado =
        await controller.eliminarEstudiante(codigoEstudiante);

    if (resultado && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Estudiante eliminado correctamente'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Estudiantes'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // FORMULARIO
            const Text(
              'Datos del Estudiante',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: codigo,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Código',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: apellido,
              decoration: const InputDecoration(
                labelText: 'Apellido',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: nombre,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: edad,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: carrera,
              decoration: const InputDecoration(
                labelText: 'Carrera',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: telefono,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Número de teléfono',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // BOTONES
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [

                ElevatedButton.icon(
                  onPressed: guardarEstudiante,
                  icon: const Icon(Icons.save),
                  label: const Text('Registrar'),
                ),

                ElevatedButton.icon(
                  onPressed: buscarEstudiante,
                  icon: const Icon(Icons.search),
                  label: const Text('Buscar'),
                ),

                ElevatedButton.icon(
                  onPressed: actualizarEstudiante,
                  icon: const Icon(Icons.edit),
                  label: const Text('Actualizar'),
                ),

                ElevatedButton.icon(
                  onPressed: limpiarCampos,
                  icon: const Icon(Icons.cleaning_services),
                  label: const Text('Limpiar'),
                ),
              ],
            ),

            const Divider(height: 35),

            // LISTADO
            const Text(
              'Lista de Estudiantes',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            if (controller.cargando)
              const CircularProgressIndicator()
            else if (controller.estudiantes.isEmpty)
              const Text('No hay estudiantes registrados')
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.estudiantes.length,

                itemBuilder: (context, index) {

                  final estudiante =
                      controller.estudiantes[index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        '${estudiante.nombre} ${estudiante.apellido}',
                      ),

                      subtitle: Text(
                        'Código: ${estudiante.codigo}\n'
                        'Edad: ${estudiante.edad}\n'
                        'Carrera: ${estudiante.carrera}\n'
                        'Teléfono: ${estudiante.numerodetelefono}',
                      ),

                      isThreeLine: true,

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),

                        onPressed: () =>
                            eliminarEstudiante(estudiante.codigo),
                      ),

                      onTap: () {
                        codigo.text =
                            estudiante.codigo.toString();
                        apellido.text = estudiante.apellido;
                        nombre.text = estudiante.nombre;
                        edad.text = estudiante.edad.toString();
                        carrera.text = estudiante.carrera;
                        telefono.text =
                            estudiante.numerodetelefono;
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
