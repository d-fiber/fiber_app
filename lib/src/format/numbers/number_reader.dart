// Copyright (C) 2026 Fiber
//
// All rights reserved. This script, including its code and logic, is the
// exclusive property of Fiber. Redistribution, reproduction,
// or modification of any part of this script is strictly prohibited
// without prior written permission from Fiber.
//
// Conditions of use:
// - The code may not be copied, duplicated, or used, in whole or in part,
//   for any purpose without explicit authorization.
// - Redistribution of this code, with or without modification, is not
//   permitted unless expressly agreed upon by Fiber.
// - The name "Fiber" and any associated branding, logos, or
//   trademarks may not be used to endorse or promote derived products
//   or services without prior written approval.
//
// Disclaimer:
// THIS SCRIPT AND ITS CODE ARE PROVIDED "AS IS" WITHOUT WARRANTY OF ANY KIND,
// EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE, OR NON-INFRINGEMENT. IN NO EVENT SHALL
// Fiber BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
// EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING BUT NOT LIMITED TO LOSS OF USE,
// DATA, PROFITS, OR BUSINESS INTERRUPTION) ARISING OUT OF OR RELATED TO THE USE
// OR INABILITY TO USE THIS SCRIPT, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
//
// Unauthorized copying or reproduction of this script, in whole or in part,
// is a violation of applicable intellectual property laws and will result
// in legal action.

import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

/// Reads a number a user typed in their language, strictly enough that a
/// misplaced separator is refused instead of read as another number.
///
/// Without it, `1 234,5` typed in an English app would read as 12345 and a
/// typo would become a wrong amount. [read] accepts the digits of the
/// language and the ASCII ones, any kind of space where the language groups
/// with a space, and a grouping only where the language puts it; it refuses
/// everything else, `NaN` and infinity included.
///
/// ```dart
/// final reader = NumberReader(NumberFormat.decimalPattern('fr'));
/// reader.read('1 234,5'); // 1234.5
/// reader.read('1,2,3');   // null
/// ```
@internal
final class NumberReader {
  /// The decimal format whose symbols and grouping the text must follow.
  final NumberFormat format;

  /// The zero of each script of digits a user may type: ASCII,
  /// Arabic-Indic, Extended Arabic-Indic, Devanagari, Bengali and Myanmar.
  static const List<int> _digitZeros = [
    0x30,
    0x660,
    0x6F0,
    0x966,
    0x9E6,
    0x1040,
  ];

  /// The marks that set the direction of a text, which a right-to-left
  /// language puts around a sign and a user never means as part of the
  /// number.
  static final RegExp _directionMarks = RegExp(
    '[\u061C\u200E\u200F\u202A-\u202E\u2066-\u2069]',
  );

  /// The decimal separator of Arabic and Persian, `٫`, read in every
  /// language; where the language writes it, a dot is read as one too,
  /// since a Latin keyboard types a dot.
  static const String _arabicDecimal = '\u066B';

  /// The group separator of Arabic and Persian, `٬`, read in every
  /// language; where the language writes it, a comma is read as one too.
  static const String _arabicGroup = '\u066C';

  /// The spaces that may stand for one another as a separator of groups.
  static const Set<String> _spaces = {' ', '\u00A0', '\u202F'};

  /// The apostrophes that may stand for one another as a separator of
  /// groups, as Swiss German writes `1’234`.
  static const Set<String> _apostrophes = {"'", '\u2019'};

  /// A number once its symbols are made plain: a sign, digits with `,`
  /// between the groups, and a fraction after a dot.
  static final RegExp _plain = RegExp(
    r'^([+-]?)([0-9]{1,3}(?:,[0-9]+)*|[0-9]+)?(?:\.([0-9]*))?$',
  );

  /// A reader of the numbers [format] writes.
  NumberReader(this.format);

  /// The number [text] holds, `null` when it holds none or holds one
  /// written with a separator the language would not put there.
  double? read(String text) {
    final plain = _plainOf(text);
    final match = _plain.firstMatch(plain);
    if (match == null) return null;
    final whole = match[2] ?? '';
    final fraction = match[3] ?? '';
    if (whole.isEmpty && fraction.isEmpty) return null;
    if (whole.contains(',') && !_isGroupedAsWritten(whole)) return null;
    final digits = whole.replaceAll(',', '');
    return double.parse(
      '${match[1]}${digits.isEmpty ? '0' : digits}.'
      '${fraction.isEmpty ? '0' : fraction}',
    );
  }

  /// [text] with ASCII digits, `-` or `+` for its sign, `,` between its
  /// groups and `.` before its fraction, whatever the language wrote.
  String _plainOf(String text) {
    final symbols = format.symbols;
    final group = symbols.GROUP_SEP;
    final decimal = symbols.DECIMAL_SEP;
    final isArabicSeparated = decimal == _arabicDecimal;
    final buffer = StringBuffer();
    final trimmed = text.replaceAll(_directionMarks, '').trim();
    for (final rune in trimmed.runes) {
      final character = String.fromCharCode(rune);
      final digit = _digitOf(rune);
      if (digit != null) {
        buffer.write(digit);
      } else if (character == decimal ||
          character == _arabicDecimal ||
          (isArabicSeparated && character == '.')) {
        buffer.write('.');
      } else if (_isGroup(character: character, group: group) ||
          (isArabicSeparated && character == ',')) {
        buffer.write(',');
      } else if (character == symbols.MINUS_SIGN ||
          character == '-' ||
          character == '\u2212') {
        buffer.write('-');
      } else if (character == symbols.PLUS_SIGN || character == '+') {
        buffer.write('+');
      } else {
        return '';
      }
    }
    return buffer.toString();
  }

  /// Whether [character] separates groups in a language whose separator is
  /// [group].
  static bool _isGroup({required String character, required String group}) {
    if (character == group || character == _arabicGroup) return true;
    if (_spaces.contains(group)) return _spaces.contains(character);
    if (_apostrophes.contains(group)) return _apostrophes.contains(character);
    return false;
  }

  /// The ASCII digit of [rune] when it is a decimal digit of a known
  /// script, else `null`.
  static int? _digitOf(int rune) {
    for (final zero in _digitZeros) {
      if (rune >= zero && rune <= zero + 9) return rune - zero;
    }
    return null;
  }

  /// Whether [whole], ASCII digits with `,` between their groups, is
  /// grouped as the language groups it: `1,234` in English, `12,34,567` in
  /// Hindi.
  bool _isGroupedAsWritten(String whole) {
    final digits = whole.replaceAll(',', '');
    final value = int.tryParse(digits);
    if (value == null) return false;
    return _plainOf(format.format(value)) == whole;
  }
}
