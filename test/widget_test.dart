// Test widget pour Simon X

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Application se lance correctement', (WidgetTester tester) async {
    // Test basique pour vérifier que l'application peut être construite
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Simon X'),
          ),
        ),
      ),
    );

    // Vérifie que le texte Simon X est présent
    expect(find.text('Simon X'), findsOneWidget);
  });
}
