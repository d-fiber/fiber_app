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

import 'package:intl/number_symbols.dart';
import 'package:meta/meta.dart';

/// The operands Unicode CLDR reads the plural category of a number from,
/// taken from the number as written rather than from its value.
///
/// `1` and `1.0` are the same value but not the same text: English writes
/// `1 mile` and `1.0 miles`, since its one category asks for no visible
/// decimal. The operands keep what the text shows: [i] the integer digits,
/// [v] and [f] the decimals with their trailing zeros, [w] and [t] the
/// decimals without them.
///
/// ```dart
/// final operands = PluralOperands.parse('1.50');
/// operands.i; // 1
/// operands.v; // 2
/// operands.f; // 50
/// operands.t; // 5
/// ```
@immutable
final class PluralOperands {
  /// The absolute value of the number, decimals included.
  final double n;

  /// The integer digits of the number.
  final int i;

  /// How many decimals are written, trailing zeros included.
  final int v;

  /// How many decimals are written once the trailing zeros are dropped.
  final int w;

  /// The decimals as an integer, trailing zeros included: 50 for `1.50`.
  final int f;

  /// The decimals as an integer without the trailing zeros: 5 for `1.50`.
  final int t;

  /// The zeros at the end of the decimals.
  static final RegExp _trailingZeros = RegExp(r'0+$');

  /// The code unit of the ASCII `0`.
  static const int _asciiZero = 0x30;

  /// How far the code unit of `9` is from the one of `0` in any digits.
  static const int _lastDigit = 9;

  /// The operands of a number written [i].[f], with [v] decimals of which
  /// [w] remain once the trailing zeros are dropped, leaving [t].
  const PluralOperands({
    required this.n,
    required this.i,
    required this.v,
    required this.w,
    required this.f,
    required this.t,
  });

  /// The operands of [number], written with ASCII digits and a dot for the
  /// decimal separator, without a sign: `1`, `1.0`, `1234.50`.
  factory PluralOperands.parse(String number) {
    final dot = number.indexOf('.');
    final whole = dot < 0 ? number : number.substring(0, dot);
    final decimals = dot < 0 ? '' : number.substring(dot + 1);
    final significant = decimals.replaceFirst(_trailingZeros, '');
    return PluralOperands(
      n: double.tryParse(number) ?? 0,
      i: int.tryParse(whole) ?? 0,
      v: decimals.length,
      w: significant.length,
      f: int.tryParse(decimals) ?? 0,
      t: int.tryParse(significant) ?? 0,
    );
  }

  /// The operands of [text], a number as a `NumberFormat` with [symbols]
  /// wrote it: its digits and its decimal separator are read, its sign,
  /// grouping separators and any other character are skipped, so that
  /// `-1 234,50` in French gives the operands of `1234.50`.
  factory PluralOperands.written({
    required String text,
    required NumberSymbols symbols,
  }) {
    final zero = symbols.ZERO_DIGIT.codeUnitAt(0);
    final separator = symbols.DECIMAL_SEP;
    final ascii = StringBuffer();
    var index = 0;
    while (index < text.length) {
      final unit = text.codeUnitAt(index);
      if (unit >= zero && unit <= zero + _lastDigit) {
        ascii.writeCharCode(_asciiZero + unit - zero);
      } else if (unit >= _asciiZero && unit <= _asciiZero + _lastDigit) {
        ascii.writeCharCode(unit);
      } else if (separator.isNotEmpty && text.startsWith(separator, index)) {
        ascii.write('.');
        index += separator.length;
        continue;
      }
      index++;
    }
    return PluralOperands.parse(ascii.toString());
  }

  /// The exponent of a compact number such as `1.2M`; always 0, since no
  /// helper picks a plural form for a compact number.
  int get e => 0;
}
