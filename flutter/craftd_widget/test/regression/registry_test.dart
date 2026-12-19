import 'package:craftd_widget/presentation/builder/craftd_builder_manager.dart';
import 'package:craftd_widget/presentation/ui/button/craftd_button_builder.dart';
import 'package:craftd_widget/presentation/ui/empty/craftd_empty_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('add replaces registrations and misses reuse empty builder', () {
    final manager = CraftDBuilderManager();
    final replacement = CraftDButtonBuilder();
    expect(manager.add([replacement]), same(manager));
    expect(manager.getBuilder('CraftDButton'), same(replacement));
    expect(manager.getBuilder('missing'), isA<CraftDEmptyBuilder>());
    expect(manager.getBuilder('missing'), same(manager.getBuilder('other')));
  });
  test('lookup does not persist legacy overrides into registrations', () {
    final manager = CraftDBuilderManager();
    final original = manager.getBuilder('CraftDButton');
    final override = CraftDButtonBuilder();
    manager.customBuilders['CraftDButton'] = override;
    expect(manager.getBuilder('CraftDButton'), same(override));
    manager.customBuilders.clear();
    expect(manager.getBuilder('CraftDButton'), same(original));
  });
}
