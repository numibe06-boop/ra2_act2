
import 'package:flutter/material.dart';
import '../widgets/date_of_birth_field.dart';

/// Pantalla 2: té una imatge d'asset de fons i contingut llegible a sobre.
class Screen2 extends StatelessWidget {
  const Screen2({super.key, this.birthDate});

  /// Data rebuda de la Pantalla 1 (pot ser null).
  final DateTime? birthDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla 2')),
      body: Container(
        // La imatge es posa com a decoració de fons.
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/fons.jpg'),
            fit: BoxFit.cover, // omple la pantalla sense deformar
            // Capa fosca perquè el text sigui llegible sobre la imatge.
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.45),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    birthDate == null
                        ? 'No has triat cap data'
                        : 'Data triada: ${DateOfBirthField.format(birthDate!)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  // Segon ús del widget reutilitzable.
                  DateOfBirthField(
                    label: 'Data de naixement (germà/na)',
                    onChanged: (_) {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}