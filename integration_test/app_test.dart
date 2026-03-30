import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_application_1/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Teste de Aceitação', () {
    testWidgets('Validar mensagem de boas-vindas', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Verifica se o texto do seu main.dart aparece
      expect(find.text('Olá, o meu nome é Lourenço'), findsOneWidget);
    });
  });
}