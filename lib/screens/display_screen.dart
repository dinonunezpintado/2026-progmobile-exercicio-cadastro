import 'package:flutter/material.dart';

class DisplayScreen extends StatelessWidget {
  final String name;
  final String email;
  final String phone;

  DisplayScreen({
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Datos Ingresados")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text("Nombre: $name"),
                    Text("Email: $email"),
                    Text("Teléfono: $phone"),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Volver"),
            )
          ],
        ),
      ),
    );
  }
}