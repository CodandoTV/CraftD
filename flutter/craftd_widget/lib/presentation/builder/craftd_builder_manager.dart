import '../ui/button/craftd_button_builder.dart';
import '../ui/empty/craftd_empty_builder.dart';
import '../ui/text/craftd_text_builder.dart';
import 'craftd_builder.dart';

class CraftDBuilderManager {
  final Map<String, CraftDBuilder> _builders = {
    CraftDButtonBuilder.keyBuilder: CraftDButtonBuilder(),
    CraftDTextBuilder.keyBuilder: CraftDTextBuilder(),
  };

  // Legacy overrides remain supported; prefer add() for new registrations.
  final Map<String, CraftDBuilder> customBuilders = {};

  static const CraftDEmptyBuilder _emptyBuilder = CraftDEmptyBuilder();

  CraftDBuilderManager add(List<CraftDBuilder> arrayCraftDBuilder) {
    for (var it in arrayCraftDBuilder) {
      _builders[it.key] = it;
    }
    return this;
  }

  CraftDBuilder getBuilder(String key) {
    return customBuilders[key] ?? _builders[key] ?? _emptyBuilder;
  }
}
