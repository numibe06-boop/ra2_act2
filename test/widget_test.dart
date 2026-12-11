// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:practica_ra2_1/main.dart';

void main() {
  testWidgets('Formulari, navegació i retorn de dades', (tester) async {
    await tester.pumpWidget(const MyApp());

    // Omplim els camps de text.
    await tester.enterText(find.byType(TextFormField).at(0), 'Anna');
    await tester.enterText(find.byType(TextFormField).at(1), 'anna@test.cat');

    // Triem una ciutat al dropdown.
    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Girona').last);
    await tester.pumpAndSettle();

    // Marquem el checkbox i enviem.
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.tap(find.text('Enviar'));
    await tester.pumpAndSettle();

    // Som a la pantalla 2.
    expect(find.text('Nom: Anna'), findsOneWidget);

    // Tornem i comprovem el valor retornat.
    await tester.tap(find.text('Confirmar i tornar'));
    await tester.pumpAndSettle();
    expect(find.text('Resposta de la pantalla 2: Dades confirmades'),
        findsOneWidget);
  });
}