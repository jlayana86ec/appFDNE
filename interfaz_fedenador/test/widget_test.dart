
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fedenador/main.dart';

void main() {
  testWidgets('FEDENADOR - prueba de inicio',
      (WidgetTester tester) async {

    // Mostrar la aplicación.
    await tester.pumpWidget(const FedenadorApp());

    // Comprobar que se construya correctamente.
    expect(find.byType(FedenadorApp), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);

    // Cerrar la aplicación dentro de la prueba.
    await tester.pumpWidget(const SizedBox.shrink());

    // Permitir que termine el temporizador pendiente.
    await tester.pump(const Duration(seconds: 3));
  });
}
