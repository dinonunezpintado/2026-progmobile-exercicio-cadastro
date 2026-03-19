import 'package:flutter/material.dart';
import 'display_screen.dart';
import '../widgets/custom_text_field.dart';

class FormScreen extends StatelessWidget {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telefonoController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text("Formulario de Inscripción"),
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(
              controller: nombreController,
              label: "Nombre",
            ),
            SizedBox(height: 10),

            CustomTextField(
              controller: emailController,
              label: "Email",
            ),
            SizedBox(height: 10),

            CustomTextField(
              controller: telefonoController,
              label: "Teléfono",
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DisplayScreen(
                      name: nombreController.text,
                      email: emailController.text,
                      phone: telefonoController.text,
                    ),
                  ),
                );
              },
              child: Text("Enviar"),
            ),
          ],
        ),
      ),
    );
  }
}