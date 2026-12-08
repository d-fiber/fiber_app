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

import 'package:fiber_app/src/values/kit_common/arithmetic/rounding_mode.dart';
import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:fiber_app/src/values/measure/numbers/finite_value.dart';
import 'package:fiber_app/src/values/measure/numbers/number_text.dart';
import 'package:fiber_app/src/values/measure/numbers/steps.dart';
import 'package:fiber_app/src/values/measure/parsing/measure_reader.dart';
import 'package:fiber_app/src/values/measure/parsing/parse_outcome.dart';
import 'package:fiber_app/src/values/measure/quantities/temperature_delta.dart';
import 'package:fiber_app/src/values/measure/units/temperature_unit.dart';
import 'package:meta/meta.dart';

/// A temperature, a point on a scale such as 21 °C, in any
/// [TemperatureUnit].
///
/// A temperature is not a linear measure: 20 °C is not twice 10 °C, and two
/// temperatures never add up. So it has no `+` between temperatures and no
/// product by a number. What separates two temperatures is a
/// [TemperatureDelta], given by [difference]; a temperature plus or minus a
/// delta is another temperature, as a `DateTime` plus a `Duration` is
/// another `DateTime`. A temperature is never below absolute zero.
///
/// It keeps the scale it was given, so `Temperature.celsius(21)` reads back
/// 21 exactly. Two temperatures on different scales are equal when they are
/// the same point.
///
/// ```dart
/// final inside = Temperature.celsius(21);
/// final outside = Temperature.fahrenheit(50);
/// inside.difference(outside);                   // 11 °C
/// inside + TemperatureDelta.celsius(2);         // 23 °C
/// inside.inUnit(.fahrenheit);                   // 69.8
/// Temperature.parse('21.4 °C').roundTo(step: TemperatureDelta.celsius(0.5)); // 21.5 °C
/// ```
@immutable
final class Temperature implements Comparable<Temperature> {
  /// Absolute zero, 0 K, the lowest temperature there is.
  static const Temperature absoluteZero = Temperature._(
    value: 0,
    unit: .kelvin,
  );

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Temperature, TemperatureUnit> _reader =
      MeasureReader(
        units: TemperatureUnit.values,
        build: (value, unit) => Temperature.of(value: value, unit: unit),
      );

  /// The number of degrees of [unit], exactly as it was given or computed.
  final double value;

  /// The scale [value] is read on.
  final TemperatureUnit unit;

  /// [value] degrees of the scale [unit].
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite and a
  /// [BelowAbsoluteZeroError] when it lies below absolute zero.
  factory Temperature.of({required num value, required TemperatureUnit unit}) =>
      Temperature._checked(value: finiteValue(value), unit: unit);

  /// [value] degrees Celsius.
  factory Temperature.celsius(num value) =>
      Temperature.of(value: value, unit: .celsius);

  /// [value] degrees Fahrenheit.
  factory Temperature.fahrenheit(num value) =>
      Temperature.of(value: value, unit: .fahrenheit);

  /// [value] kelvins.
  factory Temperature.kelvin(num value) =>
      Temperature.of(value: value, unit: .kelvin);

  /// The temperature written [text], a number followed by a scale, such as
  /// `21.4 °C`, `70 °F`, `21 ℃` or `300 K`.
  ///
  /// Throws a [MalformedMeasureError], an [UnknownUnitError], a
  /// [NonFiniteMeasureError] or a [BelowAbsoluteZeroError] for any other
  /// text.
  factory Temperature.parse(String text) => _reader.parse(text);

  /// [value] of [unit], or a [BelowAbsoluteZeroError] when it lies below
  /// absolute zero.
  factory Temperature._checked({
    required double value,
    required TemperatureUnit unit,
  }) {
    final temperature = Temperature._(value: value, unit: unit);
    if (value < unit.absoluteZero) {
      throw BelowAbsoluteZeroError(temperature.kelvin);
    }
    return temperature;
  }

  const Temperature._({required this.value, required this.unit});

  /// The temperature written [text], as [Temperature.parse] reads it, or
  /// `null` when [text] holds none or one below absolute zero.
  static Temperature? tryParse(String text) => switch (_reader.read(text)) {
    ParsedMeasure(:final value, :final unit) =>
      value < unit.absoluteZero
          ? null
          : Temperature._(value: value, unit: unit),
    ParseFailure() => null,
  };

  /// The temperature in degrees Celsius.
  double get celsius => inUnit(.celsius);

  /// The temperature in degrees Fahrenheit.
  double get fahrenheit => inUnit(.fahrenheit);

  /// The temperature in kelvins.
  double get kelvin => inUnit(.kelvin);

  /// The temperature on the scale [unit]: `Temperature.celsius(100)` is 212
  /// on the Fahrenheit scale.
  ///
  /// The scale of the temperature gives [value] back exactly, and 21 °C is
  /// 69.8 °F.
  double inUnit(TemperatureUnit unit) => identical(unit, this.unit)
      ? value
      : _celsius * unit.denominator / unit.numerator + unit.freezing;

  /// The same temperature read on the scale [unit].
  Temperature toUnit(TemperatureUnit unit) =>
      Temperature._(value: inUnit(unit) + 0.0, unit: unit);

  /// This temperature raised by [delta], on the scale of this temperature.
  ///
  /// Throws a [BelowAbsoluteZeroError] when a negative [delta] takes it
  /// below absolute zero.
  Temperature operator +(TemperatureDelta delta) => Temperature._checked(
    value: finiteValue(value + delta.inUnit(unit)),
    unit: unit,
  );

  /// This temperature lowered by [delta], on the scale of this temperature.
  ///
  /// Throws a [BelowAbsoluteZeroError] when it falls below absolute zero.
  Temperature operator -(TemperatureDelta delta) => Temperature._checked(
    value: finiteValue(value - delta.inUnit(unit)),
    unit: unit,
  );

  /// Whether this temperature is colder than [other].
  bool operator <(Temperature other) => compareTo(other) < 0;

  /// Whether this temperature is at most [other].
  bool operator <=(Temperature other) => compareTo(other) <= 0;

  /// Whether this temperature is warmer than [other].
  bool operator >(Temperature other) => compareTo(other) > 0;

  /// Whether this temperature is at least [other].
  bool operator >=(Temperature other) => compareTo(other) >= 0;

  /// How much warmer this temperature is than [other], negative when it is
  /// colder, in degrees of the scale of this temperature.
  ///
  /// ```dart
  /// Temperature.celsius(21).difference(Temperature.celsius(18)); // 3 °C
  /// ```
  TemperatureDelta difference(Temperature other) =>
      TemperatureDelta.of(value: value - other.inUnit(unit), unit: unit);

  /// The colder of this temperature and [other].
  Temperature min(Temperature other) => this <= other ? this : other;

  /// The warmer of this temperature and [other].
  Temperature max(Temperature other) => this >= other ? this : other;

  /// [lower] when this temperature is below it, [upper] when it is above
  /// it, and this temperature otherwise; [upper] wins when [lower] is above
  /// it.
  Temperature clamp({required Temperature lower, required Temperature upper}) =>
      max(lower).min(upper);

  /// Whether this temperature and [other] differ by at most [tolerance],
  /// whatever their scales.
  bool isCloseTo({
    required Temperature other,
    required TemperatureDelta tolerance,
  }) => (_celsius - other._celsius).abs() <= tolerance.baseValue.abs();

  /// This temperature brought to a whole number of [step]s on the scale of
  /// [step] by [rounding]: 21.4 °C to the nearest 0.5 °C is 21.5 °C, and
  /// 70.3 °F to the nearest degree Fahrenheit is 70 °F.
  ///
  /// The rounding is exact, with no `double` error. Throws an
  /// [InvalidStepError] unless [step] is
  /// above zero, and a [BelowAbsoluteZeroError] when rounding down crosses
  /// absolute zero.
  Temperature roundTo({
    required TemperatureDelta step,
    RoundingMode rounding = .halfEven,
  }) {
    if (!step.isPositive) {
      throw InvalidStepError('$step');
    }
    final count = stepCount(
      value: inUnit(step.unit),
      step: step.value,
      rounding: rounding,
    );
    return Temperature._checked(
      value: finiteValue(stepMultiple(count: count, step: step.value)),
      unit: step.unit,
    );
  }

  /// A negative number when this temperature is colder than [other], zero
  /// when they are the same, a positive number otherwise.
  @override
  int compareTo(Temperature other) {
    final left = _celsius;
    final right = other._celsius;
    if (left < right) return -1;
    return left > right ? 1 : 0;
  }

  @override
  bool operator ==(Object other) =>
      other is Temperature && other._celsius == _celsius;

  @override
  int get hashCode => (_celsius + 0.0).hashCode;

  /// The value and the symbol of the scale, such as `21 °C` or `69.8 °F`,
  /// the same in every language and meant for logs and tests.
  @override
  String toString() => '${numberText(value)} ${unit.symbol}';

  /// The temperature in degrees Celsius, what equality and ordering
  /// compare.
  double get _celsius => identical(unit, TemperatureUnit.celsius)
      ? value
      : (value - unit.freezing) * unit.numerator / unit.denominator;
}
