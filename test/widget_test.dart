import 'package:flutter_test/flutter_test.dart';
import 'package:finanzas_plus_jwt/main.dart';

void main() {
  testWidgets('Finanzas Plus app loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const FinanzasPlusApp());

    // Verifica que aparezca el texto principal de tu pantalla inicial
    expect(find.text('FINANZAS PERSONALES'), findsOneWidget);

    // Verifica que exista el botón de inicio de sesión
    expect(find.text('Iniciar Sesión'), findsOneWidget);

    // Verifica que exista el botón de registro
    expect(find.text('REGISTRO NUEVO'), findsOneWidget);
  });
}
