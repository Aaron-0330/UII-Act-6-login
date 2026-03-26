import 'package:flutter/material.dart';

class Registro extends StatelessWidget {
  const Registro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, iconTheme: const IconThemeData(color: Colors.blueAccent)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Hagalo", style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
            const Text("Crear una cuenta es gratis", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _buildInput("Nombre de Usuario"),
            _buildInput("Email"),
            _buildInput("Password", isPass: true),
            _buildInput("Confirmar Password", isPass: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
              child: const Text("Sign Up"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(String label, {bool isPass = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        obscureText: isPass,
        decoration: InputDecoration(labelText: label, border: const UnderlineInputBorder()),
      ),
    );
  }
}