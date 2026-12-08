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

import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:fiber_app/src/values/measure/parsing/unit_lookup.dart';
import 'package:fiber_app/src/values/measure/units/named_unit.dart';
import 'package:meta/meta.dart';

/// What reading a text such as `12.5 km` gave: a [ParsedMeasure] or a
/// [ParseFailure].
///
/// `parse` throws the error of a failure and `tryParse` returns `null` for
/// it, so both read a text the same way without catching an error.
@internal
sealed class ParseOutcome<U extends NamedUnit> {
  /// A number, optional spaces, then a unit that starts with neither a
  /// digit, a sign, a dot nor a comma, so `1,000 m` is refused instead of
  /// being read as 1 of the unit `,000 m`.
  static final RegExp _pattern = RegExp(
    r'^([+-]?(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)(?:[eE][+-]?[0-9]+)?)\s*'
    r'([^\s0-9.,+\-].*)$',
  );

  /// The group of [_pattern] that holds the number, read by index because a
  /// lookup by name costs more than the rest of the parse.
  static const int _numberGroup = 1;

  /// The group of [_pattern] that holds the unit.
  static const int _unitGroup = 2;

  const ParseOutcome();

  /// [text] read as a number followed by one of the units of [units].
  ///
  /// The number is a plain decimal with a dot and an optional exponent;
  /// spaces, no-break spaces included, may surround it and separate it
  /// from the unit.
  static ParseOutcome<U> read<U extends NamedUnit>({
    required String text,
    required UnitLookup<U> units,
  }) {
    final match = _pattern.firstMatch(text.trim());
    if (match == null) return ParseFailure(MalformedMeasureError(text));
    final unitText = match[_unitGroup] ?? '';
    final unit = units.find(unitText);
    if (unit == null) {
      return ParseFailure(UnknownUnitError(text: text, unitText: unitText));
    }
    final value = double.tryParse(match[_numberGroup] ?? '');
    if (value == null) return ParseFailure(MalformedMeasureError(text));
    if (!value.isFinite) return ParseFailure(NonFiniteMeasureError(value));
    return ParsedMeasure(value: value, unit: unit);
  }
}

/// A text that held [value] of [unit].
@internal
final class ParsedMeasure<U extends NamedUnit> extends ParseOutcome<U> {
  /// The number of the text.
  final double value;

  /// The unit the text named.
  final U unit;

  /// [value] of [unit].
  const ParsedMeasure({required this.value, required this.unit});
}

/// A text that held no measure, for the reason [error] gives.
@internal
final class ParseFailure<U extends NamedUnit> extends ParseOutcome<U> {
  /// The error `parse` throws for the text.
  final MeasureError error;

  /// A failure for [error].
  const ParseFailure(this.error);
}
