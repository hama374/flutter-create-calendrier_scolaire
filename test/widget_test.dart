import 'package:flutter_test/flutter_test.dart';
import 'package:calendrier_scolaire/main.dart';
import 'package:calendrier_scolaire/services/devoir_service.dart';

void main() {
  testWidgets('Test de la page Accueil', (WidgetTester tester) async {
    await tester.pumpWidget(MonApplication(service: DevoirService()));

    await tester.pumpAndSettle();

    expect(find.text('Accueil'), findsWidgets);
  });
}
