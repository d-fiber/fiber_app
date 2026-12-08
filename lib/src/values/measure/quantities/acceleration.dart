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
import 'package:fiber_app/src/values/measure/units/acceleration_unit.dart';

/// An acceleration, such as how fast a speed changes, in any
/// [AccelerationUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in meters per second squared.
///
/// ```dart
/// Acceleration.of(value: 1, unit: .standardGravity).inUnit(.meterPerSecondSquared); // 9.80665
/// ```
final class Acceleration extends Quantity<Acceleration, AccelerationUnit> {
  /// No acceleration at all.
  static const Acceleration zero = Acceleration._(
    value: 0,
    unit: .meterPerSecondSquared,
  );

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Acceleration, AccelerationUnit> _reader =
      MeasureReader(
        units: AccelerationUnit.values,
        build: (value, unit) => Acceleration.of(value: value, unit: unit),
      );

  /// [value] of [unit]: `Acceleration.of(value: 3, unit: AccelerationUnit.standardGravity)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Acceleration.of({required num value, required AccelerationUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] meters per second squared.
  Acceleration.metersPerSecondSquared(num value)
    : this.of(value: value, unit: .meterPerSecondSquared);

  /// [value] standard gravities.
  Acceleration.standardGravities(num value)
    : this.of(value: value, unit: .standardGravity);

  /// The sum of [accelerations], in the unit of the first one, or [zero] when
  /// there is none.
  factory Acceleration.sum(Iterable<Acceleration> accelerations) =>
      sumOf(measures: accelerations, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `9.81 m/s²`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Acceleration.parse(String text) => _reader.parse(text);

  const Acceleration._({required super.value, required super.unit});

  /// The measure written [text], as [Acceleration.parse] reads it, or `null` when
  /// [text] holds none.
  static Acceleration? tryParse(String text) => _reader.tryParse(text);

  /// The measure in meters per second squared.
  double get metersPerSecondSquared => inUnit(.meterPerSecondSquared);

  /// The measure in standard gravities.
  double get standardGravities => inUnit(.standardGravity);

  @override
  Acceleration create({
    required double value,
    required AccelerationUnit unit,
  }) => Acceleration._(value: value, unit: unit);
}
