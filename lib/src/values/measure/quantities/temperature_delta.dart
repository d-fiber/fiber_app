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
import 'package:fiber_app/src/values/measure/units/temperature_unit.dart';

/// A difference of temperature, such as how much warmer or colder one
/// temperature is than another, in any [TemperatureUnit].
///
/// It is what separates two `Temperature`s: only the size of a degree counts,
/// so a delta of 10 °C is a delta of 10 K and of 18 °F. A `Temperature` plus a
/// delta is a `Temperature`, while two temperatures never add up.
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in kelvins.
///
/// ```dart
/// Temperature.celsius(21).difference(Temperature.celsius(18)); // 3 °C
/// TemperatureDelta.celsius(10).inUnit(.fahrenheit); // 18.0
/// ```
final class TemperatureDelta
    extends Quantity<TemperatureDelta, TemperatureUnit> {
  /// No kelvins at all.
  static const TemperatureDelta zero = TemperatureDelta._(
    value: 0,
    unit: .kelvin,
  );

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<TemperatureDelta, TemperatureUnit> _reader =
      MeasureReader(
        units: TemperatureUnit.values,
        build: (value, unit) => TemperatureDelta.of(value: value, unit: unit),
      );

  /// [value] of [unit]: `TemperatureDelta.of(value: 3, unit: TemperatureUnit.celsius)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  TemperatureDelta.of({required num value, required TemperatureUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] kelvins.
  TemperatureDelta.kelvins(num value) : this.of(value: value, unit: .kelvin);

  /// [value] degrees Celsius.
  TemperatureDelta.celsius(num value) : this.of(value: value, unit: .celsius);

  /// [value] degrees Fahrenheit.
  TemperatureDelta.fahrenheit(num value)
    : this.of(value: value, unit: .fahrenheit);

  /// The sum of [deltas], in the unit of the first one, or [zero] when
  /// there is none.
  factory TemperatureDelta.sum(Iterable<TemperatureDelta> deltas) =>
      sumOf(measures: deltas, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `5 °C`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory TemperatureDelta.parse(String text) => _reader.parse(text);

  const TemperatureDelta._({required super.value, required super.unit});

  /// The measure written [text], as [TemperatureDelta.parse] reads it, or `null` when
  /// [text] holds none.
  static TemperatureDelta? tryParse(String text) => _reader.tryParse(text);

  /// The measure in kelvins.
  double get kelvins => inUnit(.kelvin);

  /// The measure in degrees Celsius.
  double get celsius => inUnit(.celsius);

  /// The measure in degrees Fahrenheit.
  double get fahrenheit => inUnit(.fahrenheit);

  @override
  TemperatureDelta create({
    required double value,
    required TemperatureUnit unit,
  }) => TemperatureDelta._(value: value, unit: unit);
}
