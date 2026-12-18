import 'package:craftd_example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('example renders the JSON and handles its button action',
      (tester) async {
    await tester.pumpWidget(const CraftDExample());
    expect(find.text('Welcome to CraftD'), findsOneWidget);
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('Continue action received'), findsOneWidget);
  });
}
