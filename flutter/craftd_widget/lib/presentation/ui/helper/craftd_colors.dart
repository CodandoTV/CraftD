import 'package:flutter/material.dart';

class CraftDColor {
  /// Missing or invalid colors leave the host style unchanged.
  static Color? hexToColor(String? hexColor) {
    if (hexColor == null) return null;
    var hex = hexColor.replaceFirst(RegExp(r'^#'), '');
    if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) return null;
    if (hex.length == 3) {
      hex = hex.split('').map((digit) => '$digit$digit').join();
    }
    if (hex.length == 6) hex = 'FF$hex';
    if (hex.length != 8) return null;
    final value = int.tryParse(hex, radix: 16);
    return value == null ? null : Color(value);
  }
}
