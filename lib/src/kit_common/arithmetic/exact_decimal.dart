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

import 'package:meta/meta.dart';

/// A decimal number held exactly, as [unscaled] divided by ten to the power
/// [scale]: 19.99 is 1999 with a scale of 2.
///
/// Use it to compute with a decimal such as a price or a step without the
/// error of a `double`: a double cannot hold 0.1, so 1.15 kilograms rounded
/// to the nearest 0.1 kilogram on doubles gives 1.1. An [ExactDecimal]
/// keeps 0.1 as one tenth.
///
/// ```dart
/// final price = ExactDecimal.tryParse('19.99'); // 1999, scale 2
/// final factor = ExactDecimal.ofNum(0.1);       // 1, scale 1
/// factor?.toDouble();                           // 0.1
/// ```
@immutable
final class ExactDecimal {
  /// The largest power of ten a text may carry.
  static const int _largestExponent = 400;

  /// A plain decimal: an optional sign, digits with an optional dot, and an
  /// optional exponent.
  static final RegExp _pattern = RegExp(
    r'^([+-])?([0-9]*)(?:\.([0-9]*))?(?:[eE]([+-]?[0-9]+))?$',
  );

  /// The group of [_pattern] that holds the sign, read by index because a
  /// lookup by name costs more than the rest of the parse.
  static const int _signGroup = 1;

  /// The group of [_pattern] that holds the digits before the dot.
  static const int _wholeGroup = 2;

  /// The group of [_pattern] that holds the digits after the dot.
  static const int _fractionGroup = 3;

  /// The group of [_pattern] that holds the exponent.
  static const int _exponentGroup = 4;

  /// The digits of the number, the decimal point left out.
  final BigInt unscaled;

  /// How many of the last digits of [unscaled] come after the decimal
  /// point, 0 or more.
  final int scale;

  /// The number [unscaled] divided by ten to the power [scale].
  const ExactDecimal({required this.unscaled, required this.scale});

  /// The number [value] exactly: an `int` as it is, a `double` as the
  /// shortest decimal that reads back as the same double, so `0.1` is one
  /// tenth. `null` for a double that is not finite.
  static ExactDecimal? ofNum(num value) {
    if (value is int) {
      return ExactDecimal(unscaled: BigInt.from(value), scale: 0);
    }
    if (!value.isFinite) return null;
    return tryParse('$value');
  }

  /// The decimal written [text], such as `19.99`, `-0.5`, `.5`, `3.` or
  /// `1.5e3`, `null` when [text] holds anything else.
  ///
  /// The decimal point is always a dot and no grouping or space is read:
  /// reading what a user typed in their language belongs to `format`. An
  /// exponent beyond 400 is refused, so a text such as `1e999999999` cannot
  /// stall the app.
  static ExactDecimal? tryParse(String text) {
    final match = _pattern.firstMatch(text);
    if (match == null) return null;
    final whole = match[_wholeGroup] ?? '';
    final fraction = match[_fractionGroup] ?? '';
    if (whole.isEmpty && fraction.isEmpty) return null;
    final exponent = int.tryParse(match[_exponentGroup] ?? '0');
    if (exponent == null || exponent.abs() > _largestExponent) return null;
    final digits = BigInt.parse('$whole$fraction');
    final unscaled = match[_signGroup] == '-' ? -digits : digits;
    final scale = fraction.length - exponent;
    if (scale < 0) {
      return ExactDecimal(
        unscaled: unscaled * BigInt.from(10).pow(-scale),
        scale: 0,
      );
    }
    return ExactDecimal(unscaled: unscaled, scale: scale);
  }

  /// Ten to the power [scale], what [unscaled] is divided by.
  BigInt get denominator => BigInt.from(10).pow(scale);

  /// Whether the number is zero.
  bool get isZero => unscaled == BigInt.zero;

  /// The `double` nearest to this number.
  double toDouble() => double.parse('${unscaled}e-$scale');
}
