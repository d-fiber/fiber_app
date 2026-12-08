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
import 'package:fiber_app/src/values/measure/numbers/finite_value.dart';
import 'package:fiber_app/src/values/measure/parsing/feet_and_inches.dart';
import 'package:fiber_app/src/values/measure/parsing/measure_reader.dart';
import 'package:fiber_app/src/values/measure/quantities/quantity.dart';
import 'package:fiber_app/src/values/measure/quantities/quantity_sum.dart';
import 'package:fiber_app/src/values/measure/units/length_unit.dart';

/// A length, such as a distance, a size or a height, in any [LengthUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in meters.
///
/// ```dart
/// final leg = Length.kilometers(1.5) + Length.meters(250); // 1.75 km
/// leg.inUnit(.mile); // 1.087...
/// Length.of(value: 5, unit: .foot) + Length.of(value: 11, unit: .inch); // 5.916... ft
/// Length.parse('12.5 km'); // 12.5 km
/// ```
final class Length extends Quantity<Length, LengthUnit> {
  /// No meters at all.
  static const Length zero = Length._(value: 0, unit: .meter);

  /// Reads a length from a text that names one of its units.
  static final MeasureReader<Length, LengthUnit> _reader = MeasureReader(
    units: LengthUnit.values,
    build: (value, unit) => Length.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Length.of(value: 3, unit: LengthUnit.kilometer)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Length.of({required num value, required LengthUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] meters.
  Length.meters(num value) : this.of(value: value, unit: .meter);

  /// [value] kilometers.
  Length.kilometers(num value) : this.of(value: value, unit: .kilometer);

  /// [value] centimeters.
  Length.centimeters(num value) : this.of(value: value, unit: .centimeter);

  /// [value] millimeters.
  Length.millimeters(num value) : this.of(value: value, unit: .millimeter);

  /// [value] inches.
  Length.inches(num value) : this.of(value: value, unit: .inch);

  /// [value] feet.
  Length.feet(num value) : this.of(value: value, unit: .foot);

  /// [value] miles.
  Length.miles(num value) : this.of(value: value, unit: .mile);

  /// The sum of [lengths], in the unit of the first one, or [zero] when there is
  /// none.
  factory Length.sum(Iterable<Length> lengths) =>
      sumOf(measures: lengths, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `12.5 km`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  ///
  /// Feet and inches may also be written together, such as `5'11"` or
  /// `5′ 11″`, which gives 71 inches.
  factory Length.parse(String text) =>
      _ofFeetAndInches(text) ?? _reader.parse(text);

  const Length._({required super.value, required super.unit});

  /// The measure written [text], as [Length.parse] reads it, or `null` when
  /// [text] holds none.
  static Length? tryParse(String text) =>
      _ofFeetAndInches(text) ?? _reader.tryParse(text);

  /// The measure in meters.
  double get meters => inUnit(.meter);

  /// The measure in kilometers.
  double get kilometers => inUnit(.kilometer);

  /// The measure in centimeters.
  double get centimeters => inUnit(.centimeter);

  /// The measure in millimeters.
  double get millimeters => inUnit(.millimeter);

  /// The measure in inches.
  double get inches => inUnit(.inch);

  /// The measure in feet.
  double get feet => inUnit(.foot);

  /// The measure in miles.
  double get miles => inUnit(.mile);

  @override
  Length create({required double value, required LengthUnit unit}) =>
      Length._(value: value, unit: unit);

  /// The length [text] holds when it is feet followed by inches, such as
  /// `5'11"`, in inches; `null` for any other text.
  static Length? _ofFeetAndInches(String text) {
    final inches = inchesOfFeetAndInches(text);
    return inches == null ? null : Length.of(value: inches, unit: .inch);
  }
}
