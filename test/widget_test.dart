import 'package:flutter_test/flutter_test.dart';
import 'package:antojados_mobile/main.dart';

void main() {
  testWidgets('Prueba de humo de Antojados', (WidgetTester tester) async {
    await tester.pumpWidget(const AntojadosApp());
    expect(find.text('Bienvenido a Antojados 🍴'), findsOneWidget);
  });
}