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
import 'package:fiber_app/src/values/measure/units/power_unit.dart';

/// A power, such as the output of an engine, a charger or a heater, in any
/// [PowerUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in watts.
///
/// ```dart
/// Power.kilowatts(100).inUnit(.metricHorsepower); // 135.96...
/// ```
final class Power extends Quantity<Power, PowerUnit> {
  /// No watts at all.
  static const Power zero = Power._(value: 0, unit: .watt);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Power, PowerUnit> _reader = MeasureReader(
    units: PowerUnit.values,
    build: (value, unit) => Power.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Power.of(value: 3, unit: PowerUnit.kilowatt)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Power.of({required num value, required PowerUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] watts.
  Power.watts(num value) : this.of(value: value, unit: .watt);

  /// [value] kilowatts.
  Power.kilowatts(num value) : this.of(value: value, unit: .kilowatt);

  /// [value] mechanical horsepower.
  Power.horsepower(num value) : this.of(value: value, unit: .horsepower);

  /// The sum of [powers], in the unit of the first one, or [zero] when there is
  /// none.
  factory Power.sum(Iterable<Power> powers) =>
      sumOf(measures: powers, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `7.4 kW`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Power.parse(String text) => _reader.parse(text);

  const Power._({required super.value, required super.unit});

  /// The measure written [text], as [Power.parse] reads it, or `null` when
  /// [text] holds none.
  static Power? tryParse(String text) => _reader.tryParse(text);

  /// The measure in watts.
  double get watts => inUnit(.watt);

  /// The measure in kilowatts.
  double get kilowatts => inUnit(.kilowatt);

  /// The measure in mechanical horsepower.
  double get horsepower => inUnit(.horsepower);

  @override
  Power create({required double value, required PowerUnit unit}) =>
      Power._(value: value, unit: unit);
}
