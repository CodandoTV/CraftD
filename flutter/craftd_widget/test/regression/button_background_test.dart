import 'package:craftd_widget/data/model/button/button_properties.dart';
import 'package:craftd_widget/presentation/ui/button/craftd_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
      'background colors the surface, label stays transparent and tap fires once',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: RepaintBoundary(
      key: const ValueKey('button'),
      child: CraftDButton(
        buttonProperties: const ButtonProperties(
            text: 'Continue',
            backgroundHex: '#FFA500',
            textColorHex: '#000000'),
        callback: () => taps++,
      ),
    ))));
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.style!.backgroundColor!.resolve({}), const Color(0xFFFFA500));
    final text = tester.widget<Text>(find.text('Continue'));
    expect(text.style!.backgroundColor, isNull);
    await expectLater(find.byKey(const ValueKey('button')),
        matchesGoldenFile('goldens/button_background.png'));
    await tester.tap(find.byType(ElevatedButton));
    expect(taps, 1);
  });
}
