import 'package:flutter/material.dart';

class HagaloPage extends StatelessWidget {
  const HagaloPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("hagalo", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        automaticallyImplyLeading: false, // Quita la flecha de atrás para que parezca inicio real
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 100, color: Colors.blueAccent),
            const SizedBox(height: 20),
            const Text("¡Ingreso Exitoso!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
              child: const Text("Cerrar Sesión"),
            )
          ],
        ),
      ),
    );
  }
}