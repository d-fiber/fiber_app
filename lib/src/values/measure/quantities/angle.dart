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
import 'package:fiber_app/src/values/measure/parsing/measure_reader.dart';
import 'package:fiber_app/src/values/measure/quantities/quantity.dart';
import 'package:fiber_app/src/values/measure/quantities/quantity_sum.dart';
import 'package:fiber_app/src/values/measure/units/angle_unit.dart';

/// An angle, such as a heading, a slope or a rotation, in any [AngleUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in radians.
///
/// ```dart
/// Angle.degrees(90).inUnit(.radian); // 1.5707963267948966
/// Angle.degrees(-90).normalized(); // 270 °
/// ```
final class Angle extends Quantity<Angle, AngleUnit> {
  /// No radians at all.
  static const Angle zero = Angle._(value: 0, unit: .radian);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Angle, AngleUnit> _reader = MeasureReader(
    units: AngleUnit.values,
    build: (value, unit) => Angle.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Angle.of(value: 3, unit: AngleUnit.degree)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Angle.of({required num value, required AngleUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] radians.
  Angle.radians(num value) : this.of(value: value, unit: .radian);

  /// [value] degrees.
  Angle.degrees(num value) : this.of(value: value, unit: .degree);

  /// [value] turns.
  Angle.turns(num value) : this.of(value: value, unit: .turn);

  /// The sum of [angles], in the unit of the first one, or [zero] when there is
  /// none.
  factory Angle.sum(Iterable<Angle> angles) =>
      sumOf(measures: angles, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `45°`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Angle.parse(String text) => _reader.parse(text);

  const Angle._({required super.value, required super.unit});

  /// The measure written [text], as [Angle.parse] reads it, or `null` when
  /// [text] holds none.
  static Angle? tryParse(String text) => _reader.tryParse(text);

  /// The measure in radians.
  double get radians => inUnit(.radian);

  /// The measure in degrees.
  double get degrees => inUnit(.degree);

  /// The measure in turns.
  double get turns => inUnit(.turn);

  @override
  Angle create({required double value, required AngleUnit unit}) =>
      Angle._(value: value, unit: unit);

  /// The same direction within one turn, from zero up to a full turn
  /// excluded, in the unit of this angle: -90° is 270° and 450° is 90°.
  Angle normalized() {
    final turn = AngleUnit.turn.factor / unit.factor;
    return Angle._(value: value % turn, unit: unit);
  }
}
