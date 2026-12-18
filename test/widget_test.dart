import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practica_ra2_2/screens/screen2.dart';
import 'package:practica_ra2_2/widgets/date_of_birth_field.dart';

void main() {
  testWidgets('El camp de data mostra i actualitza el valor triat',
          (tester) async {
        DateTime? rebuda;

        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
            body: DateOfBirthField(
              initialDate: DateTime(2000, 1, 10),
              onChanged: (d) => rebuda = d,
            ),
          ),
        ));

        // Valor inicial formatat.
        expect(find.text('10/01/2000'), findsOneWidget);

        // Obrim el selector, triem el dia 15 i acceptem.
        await tester.tap(find.byType(DateOfBirthField));
        await tester.pumpAndSettle();
        await tester.tap(find.text('15'));
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();

        expect(find.text('15/01/2000'), findsOneWidget);
        expect(rebuda, DateTime(2000, 1, 15));
      });

  testWidgets('La Pantalla 2 es construeix amb la imatge de fons',
          (tester) async {
        await tester.pumpWidget(MaterialApp(
          home: Screen2(birthDate: DateTime(2000, 1, 15)),
        ));

        expect(find.byType(Screen2), findsOneWidget);
        expect(find.text('Data triada: 15/01/2000'), findsOneWidget);

        // Comprovem que hi ha un Container amb DecorationImage.
        final conteIMatge = find.byWidgetPredicate((w) =>
        w is Container &&
            w.decoration is BoxDecoration &&
            (w.decoration as BoxDecoration).image != null);
        expect(conteIMatge, findsOneWidget);
        expect(tester.takeException(), isNull);
      });
}