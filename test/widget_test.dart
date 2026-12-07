import 'package:flutter_test/flutter_test.dart';
import 'package:calendrier_scolaire/main.dart';

void main() {
  testWidgets('Test de la page Accueil', (WidgetTester tester) async {
    await tester.pumpWidget(const MonApplication());

    expect(find.text('Accueil'), findsOneWidget);
  });
}
