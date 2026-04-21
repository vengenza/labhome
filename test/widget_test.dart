// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:labhome/app_language.dart';
import 'package:labhome/main.dart';

void main() {
  testWidgets('Onboarding screen renders core content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const LabhomeApp(initialLanguage: AppLanguage.fr),
    );

    expect(find.text('LABHOME'), findsWidgets);
    expect(
      find.text('Résultats de laboratoire livrés à votre porte'),
      findsOneWidget,
    );
    expect(find.text('Commencer'), findsOneWidget);
    expect(find.text('Se connecter'), findsOneWidget);
  });

  testWidgets('Commencer opens role selection screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const LabhomeApp(initialLanguage: AppLanguage.fr),
    );

    final commencerButton = find.text('Commencer');
    await tester.ensureVisible(commencerButton);
    await tester.tap(commencerButton);
    await tester.pumpAndSettle();

    expect(find.text('Retour'), findsOneWidget);
    expect(find.text('Sélectionnez votre\nrôle'), findsOneWidget);
    expect(find.text('Je suis un patient'), findsOneWidget);
    expect(find.text('Je suis un agent\nde livraison'), findsOneWidget);
  });

  testWidgets('Patient role opens login screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const LabhomeApp(initialLanguage: AppLanguage.fr),
    );

    final commencerButton = find.text('Commencer');
    await tester.ensureVisible(commencerButton);
    await tester.tap(commencerButton);
    await tester.pumpAndSettle();

    final patientRole = find.text('Je suis un patient');
    await tester.ensureVisible(patientRole);
    await tester.tap(patientRole);
    await tester.pumpAndSettle();

    expect(find.text('Connexion'), findsWidgets);
    expect(find.text('Connexion en tant que patient'), findsOneWidget);
    expect(find.text('Mot de passe oublié ?'), findsOneWidget);
  });
}
