import 'package:flutter/material.dart';
import '../controladores/DatosPersonalesController.dart';

class PantallaDatosPersonales extends StatefulWidget {
  final bool modoOscuro;
  final ValueChanged<bool> onCambiarModoOscuro;

  const PantallaDatosPersonales({
    super.key,
    required this.modoOscuro,
    required this.onCambiarModoOscuro,
  });

  @override
  State<PantallaDatosPersonales> createState() => _PantallaDatosPersonalesState();
}

class _PantallaDatosPersonalesState extends State<PantallaDatosPersonales> {
  final DatosPersonalesController _controller = DatosPersonalesController();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();

  String? _carreraSeleccionada;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarDatosIniciales();
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _edadController.dispose();
    super.dispose();
  }

  Future<void> _cargarDatosIniciales() async {
    final nombre = await _controller.cargarNombre();
    final edad = await _controller.cargarEdad();
    final carrera = await _controller.cargarCarrera();

    if (!mounted) return;
    setState(() {
      _nombreController.text = nombre;
      _edadController.text = edad != null ? edad.toString() : '';
      _carreraSeleccionada = carrera;
      _cargando = false;
    });
  }

  Future<void> _guardarDatos() async {
    final nombre = _nombreController.text.trim();
    final textoEdad = _edadController.text.trim();
    final int? edad = textoEdad.isEmpty ? null : int.tryParse(textoEdad);

    if (textoEdad.isNotEmpty && edad == null) {
      _mostrarMensaje('Ingresa una edad válida');
      return;
    }

    await _controller.guardarNombre(nombre);
    await _controller.guardarEdad(edad);
    await _controller.guardarCarrera(_carreraSeleccionada);

    if (!mounted) return;
    _mostrarMensaje('Datos guardados correctamente');
  }

  Future<void> _eliminarDatos() async {
    await _controller.eliminarDatosPersonales();

    if (!mounted) return;
    setState(() {
      _nombreController.clear();
      _edadController.clear();
      _carreraSeleccionada = null;
    });
    _mostrarMensaje('Datos eliminados');
  }

  void _mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Datos Personales'),
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SwitchListTile(
                    title: const Text('Modo oscuro'),
                    value: widget.modoOscuro,
                    onChanged: (valor) async {
                      await _controller.guardarModoOscuro(valor);
                      widget.onCambiarModoOscuro(valor);
                    },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _nombreController,
                    decoration: const InputDecoration(
                      labelText: 'Nombre del estudiante',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _edadController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Edad',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _carreraSeleccionada,
                    decoration: const InputDecoration(
                      labelText: 'Carrera profesional',
                      border: OutlineInputBorder(),
                    ),
                    hint: const Text('Selecciona una carrera'),
                    items: DatosPersonalesController.carrerasDisponibles
                        .map(
                          (carrera) => DropdownMenuItem<String>(
                            value: carrera,
                            child: Text(carrera),
                          ),
                        )
                        .toList(),
                    onChanged: (valor) {
                      setState(() {
                        _carreraSeleccionada = valor;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _guardarDatos,
                    child: const Text('Guardar datos'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _eliminarDatos,
                    child: const Text('Eliminar datos'),
                  ),
                ],
              ),
            ),
    );
  }
}