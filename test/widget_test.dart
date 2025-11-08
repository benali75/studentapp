import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('PageAccueil affiche la liste et le bouton', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MonApplication());

    expect(find.text('Liste des étudiants'), findsOneWidget);

    expect(find.text('Nom: Alice'), findsOneWidget);
    expect(find.text('Moyenne : 17.25'), findsOneWidget);

    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);
  });

  testWidgets(
    'Cliquer sur le bouton affiche le dialogue avec la bonne moyenne',
    (WidgetTester tester) async {
      await tester.pumpWidget(MonApplication());

      await tester.tap(find.text('Calculer la moyenne de la classe'));
      await tester.pump();

      expect(find.byType(AlertDialog), findsOneWidget);

      expect(find.text('La moyenne des étudiants est : 14.35'), findsOneWidget);
    },
  );
}
