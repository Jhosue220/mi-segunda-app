import 'package:aplicativo1/pantallas/pantalla_registro_general.dart';
import 'package:flutter/material.dart';
import 'package:aplicativo1/pantallas/pantalla_contraseña.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplicativo 1',
      home: PantallaRegistroGeneral(),
    );
  }
}