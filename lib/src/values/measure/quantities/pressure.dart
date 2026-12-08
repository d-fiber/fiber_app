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
import 'package:fiber_app/src/values/measure/units/pressure_unit.dart';

/// A pressure, such as the pressure of a tyre, of the air or of the blood, in
/// any [PressureUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in pascals.
///
/// ```dart
/// Pressure.bars(2.2).inUnit(.poundPerSquareInch); // 31.908...
/// Pressure.hectopascals(1013.25) == Pressure.of(value: 1, unit: .atmosphere); // true
/// ```
final class Pressure extends Quantity<Pressure, PressureUnit> {
  /// No pascals at all.
  static const Pressure zero = Pressure._(value: 0, unit: .pascal);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Pressure, PressureUnit> _reader = MeasureReader(
    units: PressureUnit.values,
    build: (value, unit) => Pressure.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Pressure.of(value: 3, unit: PressureUnit.hectopascal)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Pressure.of({required num value, required PressureUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] pascals.
  Pressure.pascals(num value) : this.of(value: value, unit: .pascal);

  /// [value] hectopascals.
  Pressure.hectopascals(num value) : this.of(value: value, unit: .hectopascal);

  /// [value] kilopascals.
  Pressure.kilopascals(num value) : this.of(value: value, unit: .kilopascal);

  /// [value] bars.
  Pressure.bars(num value) : this.of(value: value, unit: .bar);

  /// [value] atmospheres.
  Pressure.atmospheres(num value) : this.of(value: value, unit: .atmosphere);

  /// [value] pounds per square inch.
  Pressure.poundsPerSquareInch(num value)
    : this.of(value: value, unit: .poundPerSquareInch);

  /// The sum of [pressures], in the unit of the first one, or [zero] when there
  /// is none.
  factory Pressure.sum(Iterable<Pressure> pressures) =>
      sumOf(measures: pressures, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `2.2 bar`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Pressure.parse(String text) => _reader.parse(text);

  const Pressure._({required super.value, required super.unit});

  /// The measure written [text], as [Pressure.parse] reads it, or `null` when
  /// [text] holds none.
  static Pressure? tryParse(String text) => _reader.tryParse(text);

  /// The measure in pascals.
  double get pascals => inUnit(.pascal);

  /// The measure in hectopascals.
  double get hectopascals => inUnit(.hectopascal);

  /// The measure in kilopascals.
  double get kilopascals => inUnit(.kilopascal);

  /// The measure in bars.
  double get bars => inUnit(.bar);

  /// The measure in atmospheres.
  double get atmospheres => inUnit(.atmosphere);

  /// The measure in pounds per square inch.
  double get poundsPerSquareInch => inUnit(.poundPerSquareInch);

  @override
  Pressure create({required double value, required PressureUnit unit}) =>
      Pressure._(value: value, unit: unit);
}
