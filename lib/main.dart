import 'package:flutter/material.dart';
import 'mis_pantallas/inicio_sesion.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi App Profesional',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const InicioSesion(),
    );
  }
}