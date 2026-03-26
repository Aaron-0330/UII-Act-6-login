import 'package:flutter/material.dart';
import 'mis_pantallas/bienvenidos.dart';
import 'mis_pantallas/inicio_sesion.dart';
import 'mis_pantallas/registro.dart';
import 'mis_pantallas/hagalo.dart'; // Pantalla de éxito

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hagalo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Bienvenidos(),
        '/login': (context) => const InicioSesion(),
        '/signup': (context) => const Registro(),
        '/home': (context) => const HagaloPage(),
      },
    );
  }
}