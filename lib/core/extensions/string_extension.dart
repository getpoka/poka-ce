import 'dart:math';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/theme/theme.dart';

/// String manipulation and color/number parsing extensions.
extension StringExtension on String {
  /// Parses a hex color string (e.g. "#FF0000" or "FF0000") into a [Color].
  Color toColor([Color defaultColor = PokaColors.colorFallback]) {
    try {
      final hexCodeClean = replaceAll('#', '');
      return Color(int.parse('FF$hexCodeClean', radix: 16));
    } on Exception catch (_) {
      return defaultColor;
    }
  }

  /// Formats a raw number string (e.g. "50000.5") into a localized string (e.g. "50,000.5" or "50.000,5")
  String formatAsNumber({String localeFormat = 'system'}) {
    final fmt = NumberFormat('#,##0', localeFormat == 'system' ? null : localeFormat);
    final decimalSep = fmt.symbols.DECIMAL_SEP;

    try {
      final parts = split('.');
      final intPart = parts[0].isEmpty ? '0' : parts[0];
      final formattedInt = fmt.format(int.parse(intPart));
      if (parts.length > 1) {
        return '$formattedInt$decimalSep${parts[1]}';
      }
      return formattedInt;
    } on Exception catch (_) {
      return this;
    }
  }

  /// Evaluates and formats a raw math expression string, e.g. "5000+10.5" -> "5,000 + 10,5"
  String formatMathExpression({String localeFormat = 'system'}) {
    final regex = RegExp(r'(\d+(?:\.\d*)?)|([+\-*/])');
    final matches = regex.allMatches(this);

    final buffer = StringBuffer();
    for (final match in matches) {
      final text = match.group(0)!;
      if (text == '+' || text == '-' || text == '*' || text == '/') {
        if (text == '*') {
          buffer.write(' × ');
        } else if (text == '/') {
          buffer.write(' ÷ ');
        } else {
          buffer.write(' $text ');
        }
      } else {
        buffer.write(text.formatAsNumber(localeFormat: localeFormat));
      }
    }
    return buffer.toString().trim();
  }

  /// Parses a user-entered monetary amount string into ISO 4217 minor units,
  /// scaling by 10^[precision].
  int toMinorUnits({int precision = 0}) {
    if (trim().isEmpty) return 0;
    var s = trim();
    if (s.contains('.') && s.contains(',')) {
      if (s.lastIndexOf(',') > s.lastIndexOf('.')) {
        s = s.replaceAll('.', '').replaceAll(',', '.');
      } else {
        s = s.replaceAll(',', '');
      }
    } else if (s.contains(',')) {
      s = s.replaceAll(',', '.');
    }
    final cleaned = s.replaceAll(RegExp(r'[^0-9.\-]'), '');
    final val = double.tryParse(cleaned) ?? 0.0;
    if (precision <= 0) return val.round();
    return (val * pow(10, precision)).round();
  }
}
