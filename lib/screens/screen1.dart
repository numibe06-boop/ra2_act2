
import 'package:flutter/material.dart';
import '../widgets/date_of_birth_field.dart';
import 'screen2.dart';

/// Pantalla 1: demana la data de naixement i navega a la Pantalla 2.
class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  DateTime? _birthDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla 1')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            DateOfBirthField(
              onChanged: (d) => setState(() => _birthDate = d),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Screen2(birthDate: _birthDate),
                ),
              ),
              child: const Text('Anar a la Pantalla 2'),
            ),
          ],
        ),
      ),
    );
  }
}