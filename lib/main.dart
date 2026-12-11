import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

/// Arrel de l'aplicació: configura el tema i la pantalla inicial.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RA2_1_Ac1',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const FirstScreen(),
    );
  }
}

/// PANTALLA 1: formulari. És Stateful perquè canvien valors
/// (checkbox, dropdown, text rebut de la pantalla 2).
class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  // Clau que identifica el Form i permet validar-lo des del codi.
  final _formKey = GlobalKey<FormState>();

  // Controladors: permeten llegir el text que escriu l'usuari.
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();

  // Llista predefinida d'opcions per al DropdownButton.
  static const List<String> _ciutats = [
    'Barcelona',
    'Girona',
    'Lleida',
    'Tarragona',
  ];

  String? _ciutatSeleccionada; // null = encara no triada
  bool _acceptaTermes = false; // estat del Checkbox
  bool _mostrarErrorCiutat = false;
  bool _mostrarErrorTermes = false;
  String? _resultatPantalla2; // valor retornat per la pantalla 2

  /// Allibera els controladors quan l'widget es destrueix (evita fuites de memòria).
  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  /// Valida el formulari i, si tot és correcte, navega a la pantalla 2.
  Future<void> _enviar() async {
    // validate() executa els validator de tots els TextFormField.
    final campsOk = _formKey.currentState!.validate();

    // El Dropdown i el Checkbox els validem a mà.
    setState(() {
      _mostrarErrorCiutat = _ciutatSeleccionada == null;
      _mostrarErrorTermes = !_acceptaTermes;
    });

    if (!campsOk || _mostrarErrorCiutat || _mostrarErrorTermes) return;

    // NAVEGACIÓ + RETORN DE DADES:
    // push retorna un Future que es completa quan la pantalla 2 fa pop(valor).
    final resultat = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => SecondScreen(
          nom: _nomController.text.trim(),
          email: _emailController.text.trim(),
          ciutat: _ciutatSeleccionada!,
        ),
      ),
    );

    // Després d'un await, comprovem que l'widget continua a l'arbre.
    if (!mounted) return;

    // Si l'usuari ha tancat amb la fletxa enrere, resultat és null.
    setState(() => _resultatPantalla2 = resultat);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulari')),
      body: SingleChildScrollView(
        // Permet fer scroll quan surt el teclat.
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Camp de text: Nom
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) => (valor == null || valor.trim().isEmpty)
                    ? 'Introdueix el teu nom'
                    : null,
              ),
              const SizedBox(height: 16),

              // Camp de text: correu electrònic
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correu electrònic',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Introdueix el correu';
                  }
                  // Validació simple: ha de contenir @ i un punt després.
                  final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                  return regex.hasMatch(valor.trim())
                      ? null
                      : 'Correu no vàlid';
                },
              ),
              const SizedBox(height: 16),

              // DropdownButton: tria d'una llista predefinida.
              InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Ciutat',
                  border: const OutlineInputBorder(),
                  errorText:
                      _mostrarErrorCiutat ? 'Selecciona una ciutat' : null,
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _ciutatSeleccionada,
                    isExpanded: true,
                    hint: const Text('Tria una ciutat'),
                    // Convertim cada String de la llista en un item del menú.
                    items: _ciutats
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (nou) => setState(() {
                      _ciutatSeleccionada = nou;
                      _mostrarErrorCiutat = false;
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Checkbox dins d'un CheckboxListTile (checkbox + text clicable).
              CheckboxListTile(
                value: _acceptaTermes,
                title: const Text('Accepto els termes i condicions'),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                onChanged: (valor) => setState(() {
                  _acceptaTermes = valor ?? false;
                  _mostrarErrorTermes = false;
                }),
              ),
              if (_mostrarErrorTermes)
                Text(
                  'Has d\'acceptar els termes',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              const SizedBox(height: 16),

              FilledButton(
                onPressed: _enviar,
                child: const Text('Enviar'),
              ),
              const SizedBox(height: 24),

              // Mostra el valor retornat per la pantalla 2 (si n'hi ha).
              if (_resultatPantalla2 != null)
                Text(
                  'Resposta de la pantalla 2: $_resultatPantalla2',
                  key: const Key('resultat'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// PANTALLA 2: rep les dades per constructor i retorna un text amb pop().
class SecondScreen extends StatelessWidget {
  final String nom;
  final String email;
  final String ciutat;

  const SecondScreen({
    super.key,
    required this.nom,
    required this.email,
    required this.ciutat,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resum')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nom: $nom'),
            Text('Correu: $email'),
            Text('Ciutat: $ciutat'),
            const SizedBox(height: 24),
            FilledButton(
              // pop(valor) tanca la pantalla i retorna el valor a la primera.
              onPressed: () => Navigator.pop(context, 'Dades confirmades'),
              child: const Text('Confirmar i tornar'),
            ),
          ],
        ),
      ),
    );
  }
}