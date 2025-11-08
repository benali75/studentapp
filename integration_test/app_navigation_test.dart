import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import '../lib/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Flux de navigation complet de l\'application', (
    WidgetTester tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Liste des étudiants'), findsOneWidget);

    await tester.tap(find.text('Nom: Alice'));
    await tester.pumpAndSettle();

    expect(find.text('Détails de l\'étudiant'), findsOneWidget);
    expect(find.text('Nom de l\'étudiant : Alice'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Liste des étudiants'), findsOneWidget);
    expect(find.text('Nom: Alice'), findsOneWidget);
  });
}
