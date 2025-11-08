import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  group('calculateMoyenne Logic', () {
    test('devrait calculer la moyenne correcte pour une liste non vide', () {
      final page = PageAccueil();
      final etudiants = [
        Etudiant(nom: 'A', moyenne: 10.0),
        Etudiant(nom: 'B', moyenne: 20.0),
      ];

      final moyenne = page.calculateMoyenne(etudiants);

      expect(moyenne, 15.0); // (10 + 20) / 2 = 15
    });

    test('devrait retourner 0.0 pour une liste vide', () {
      final page = PageAccueil();
      final etudiants = <Etudiant>[];

      final moyenne = page.calculateMoyenne(etudiants);

      expect(moyenne, 0.0);
    });
  });
}
