import 'dart:ui' show Size;

import 'package:calculator/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart' show ValueKey;

void main() {
  testWidgets('calculates addition', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('7'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('10'), findsOneWidget);
  });

  testWidgets('shows an error for division by zero and clears it', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('8'));
    await tester.tap(find.text('÷'));
    await tester.tap(find.byKey(const ValueKey('button-0')));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('Error'), findsOneWidget);

    await tester.tap(find.text('AC'));
    await tester.pump();
    expect(find.byKey(const ValueKey('calculator-display')), findsOneWidget);
    expect(find.text('0'), findsNWidgets(2));
  });

  testWidgets('fits a compact landscape screen', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(720, 360);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const CalculatorApp());

    expect(tester.takeException(), isNull);
    await tester.tap(find.text('7'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('fits a narrow portrait screen', (WidgetTester tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 480);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const CalculatorApp());

    expect(tester.takeException(), isNull);
    await tester.tap(find.text('7'));
    expect(tester.takeException(), isNull);
  });
}
