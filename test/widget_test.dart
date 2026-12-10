
import 'package:flutter_test/flutter_test.dart';
import 'package:agro360/main.dart';

void main() {
  testWidgets('Alerta360 Rural muestra la pantalla de inicio de sesión',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Alerta360App());

    expect(find.text('Alerta360 Rural'), findsOneWidget);
    expect(find.text('Ingresar'), findsOneWidget);
  });
}
