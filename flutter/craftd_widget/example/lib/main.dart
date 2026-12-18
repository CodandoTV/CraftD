import 'dart:convert';
import 'package:craftd_widget/data/model/base/simple_properties.dart';
import 'package:craftd_widget/presentation/builder/craftd_builder_manager.dart';
import 'package:craftd_widget/presentation/ui/craftd_dynamic.dart';
import 'package:flutter/material.dart';

void main() => runApp(const CraftDExample());

class CraftDExample extends StatelessWidget {
  const CraftDExample({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(home: const _Screen());
}

class _Screen extends StatefulWidget {
  const _Screen();

  @override
  State<_Screen> createState() => _ScreenState();
}

class _ScreenState extends State<_Screen> {
  final manager = CraftDBuilderManager();
  // This decoded list can also come from your HTTP client.
  final items = (jsonDecode('''[
    {"key":"CraftDTextView","value":{"text":"Welcome to CraftD","textColorHex":"#000000","backgroundHex":"#FFFFFF"}},
    {"key":"CraftDButton","value":{"text":"Continue","textColorHex":"#000000","backgroundHex":"#FFFFFF","actionProperties":{"deeplink":"craftd://continue"}}}
  ]''') as List).map(SimpleProperties.fromJson).toList();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('CraftD example')),
        body: CraftDynamic(
          simplePropertiesList: items,
          craftDBuilderManager: manager,
          onAction: (action) {
            // Route only deeplinks your app explicitly supports.
            if (action.deeplink == 'craftd://continue') {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Continue action received')),
              );
            }
          },
        ),
      );
}
