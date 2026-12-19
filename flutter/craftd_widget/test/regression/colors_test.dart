import 'package:craftd_widget/presentation/ui/helper/craftd_colors.dart';
import 'package:craftd_widget/presentation/ui/text/craftd_text.dart';
import 'package:craftd_widget/data/model/text/text_properties.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('missing and malformed hex values do not override the theme', () {
    for (final value in [
      null,
      '',
      '#',
      'invalid',
      '#GGGGGG',
      '#12345',
      '##FFFFFF'
    ]) {
      expect(CraftDColor.hexToColor(value), isNull, reason: '$value');
    }
    expect(CraftDColor.hexToColor('#FFF'), Colors.white);
    expect(CraftDColor.hexToColor('#FFA500'), const Color(0xFFFFA500));
    expect(CraftDColor.hexToColor('#80FFA500'), const Color(0x80FFA500));
  });
  for (final brightness in Brightness.values) {
    testWidgets('missing colors inherit host text in $brightness',
        (tester) async {
      final theme = ThemeData(brightness: brightness);
      await tester.pumpWidget(MaterialApp(
          theme: theme,
          home: const Scaffold(
            body: RepaintBoundary(
                key: ValueKey('text'),
                child: CraftDText(
                  textProperties: TextProperties(text: 'Host theme'),
                )),
          )));
      final text = tester.widget<Text>(find.text('Host theme'));
      expect(text.style!.backgroundColor, isNull);
      expect(text.style!.color, isNull);
      final rich = tester.widget<RichText>(find.descendant(
          of: find.byType(CraftDText), matching: find.byType(RichText)));
      expect((rich.text as TextSpan).style!.color,
          theme.textTheme.bodyMedium!.color);
      await expectLater(find.byKey(const ValueKey('text')),
          matchesGoldenFile('goldens/text_${brightness.name}.png'));
    });
  }
}
