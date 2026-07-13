import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto_bloc_validaciones/main.dart';

void main() {
  testWidgets('muestra branding principal de ALFLY TRAVEL', (tester) async {
    await tester.pumpWidget(const AplicacionAlflyTravel());
    await tester.pumpAndSettle();

    expect(find.text('ALFLY TRAVEL'), findsWidgets);
    expect(find.text('Crear reserva'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });
}
