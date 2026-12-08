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
import 'package:fiber_app/src/values/measure/numbers/shares.dart';
import 'package:fiber_app/src/values/measure/numbers/steps.dart';
import 'package:fiber_app/src/values/measure/units/scaled_unit.dart';
import 'package:meta/meta.dart';

/// A measure of one quantity: a finite [value] in a [unit] that is a fixed
/// multiple of the base unit of the quantity.
///
/// `Length`, `Mass`, `Volume` and the other linear quantities extend it, so
/// they share their arithmetic, their comparisons, rounding to a step and
/// sharing. A measure keeps the unit it was given: `Length.of(value: 3, unit: .foot)`
/// stays 3 feet, read back exactly, and the sum of two measures in one unit
/// is computed in that unit, without a conversion. Measures of two
/// quantities never mix: `Length + Mass` does not compile.
///
/// Two measures are equal when they hold the same amount, whatever their
/// unit: `Length.kilometers(1) == Length.meters(1000)`. The amount is
/// compared in the base unit, as a `double`, so two units whose factors a
/// `double` does not hold exactly may differ in the last bit; compare those
/// with [isCloseTo].
///
/// ```dart
/// final leg = Length.kilometers(1.5) + Length.meters(250); // 1.75 km
/// leg.inUnit(.mile);                                       // 1.0873...
/// leg.roundTo(step: Length.meters(100));                          // 1800 m
/// leg.ratio(Length.meters(250));                            // 7.0
/// ```
@immutable
abstract base class Quantity<Q extends Quantity<Q, U>, U extends ScaledUnit>
    implements Comparable<Q> {
  /// The number of [unit]s the measure holds, exactly as it was given or
  /// computed.
  final double value;

  /// The unit [value] counts.
  final U unit;

  /// [value] of [unit], which a subclass has checked to be finite.
  const Quantity({required this.value, required this.unit});

  /// A measure of the same quantity holding [value] of [unit].
  ///
  /// Every operation of [Quantity] builds its result through it, after
  /// checking that [value] is finite.
  @protected
  Q create({required double value, required U unit});

  /// The measure in the base unit of its quantity, such as meters for a
  /// length: what equality, hashing and ordering compare.
  double get baseValue => value * unit.factor;

  /// Whether the measure is exactly zero.
  bool get isZero => value == 0;

  /// Whether the measure is below zero.
  bool get isNegative => value < 0;

  /// Whether the measure is above zero.
  bool get isPositive => value > 0;

  /// The measure counted in [unit]: `Length.kilometers(1.5).inUnit(.meter)`
  /// is 1500.
  ///
  /// The measure's own unit gives [value] back exactly.
  double inUnit(U unit) =>
      identical(unit, this.unit) ? value : baseValue / unit.factor;

  /// The same measure expressed in [unit]: `Length.meters(1500)` becomes
  /// `1.5 km`.
  ///
  /// Throws a [NonFiniteMeasureError] when the value no longer fits in a
  /// `double`, such as a light year in nanometers times a billion.
  Q toUnit(U unit) => create(value: finiteValue(inUnit(unit)), unit: unit);

  /// This measure plus [other], in the unit of this measure.
  Q operator +(Q other) => _make(value + other.inUnit(unit));

  /// This measure less [other], in the unit of this measure.
  Q operator -(Q other) => _make(value - other.inUnit(unit));

  /// The opposite measure.
  Q operator -() => create(value: -value, unit: unit);

  /// This measure times [factor].
  ///
  /// Throws a [NonFiniteMeasureError] when [factor] is not finite or the
  /// product is too large for a `double`.
  Q operator *(num factor) => _make(value * factor);

  /// This measure divided by [divisor].
  ///
  /// Throws a [MeasureDivisionByZeroError] when [divisor] is zero. Use
  /// [allocate] or [split] to share a measure without losing a part.
  Q operator /(num divisor) {
    if (divisor == 0) {
      throw MeasureDivisionByZeroError('$this');
    }
    return _make(value / divisor);
  }

  /// Whether this measure is less than [other].
  bool operator <(Q other) => compareTo(other) < 0;

  /// Whether this measure is at most [other].
  bool operator <=(Q other) => compareTo(other) <= 0;

  /// Whether this measure is more than [other].
  bool operator >(Q other) => compareTo(other) > 0;

  /// Whether this measure is at least [other].
  bool operator >=(Q other) => compareTo(other) >= 0;

  /// How many times [other] fits in this measure:
  /// `Length.kilometers(1).ratio(Length.meters(250))` is 4.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [other] is zero.
  double ratio(Q other) {
    final divisor = other.inUnit(unit);
    if (divisor == 0) {
      throw MeasureDivisionByZeroError('$this');
    }
    return value / divisor;
  }

  /// The measure without its sign.
  Q abs() => isNegative ? -this : _self;

  /// The smaller of this measure and [other].
  Q min(Q other) => this <= other ? _self : other;

  /// The larger of this measure and [other].
  Q max(Q other) => this >= other ? _self : other;

  /// [lower] when this measure is below it, [upper] when it is above it,
  /// and this measure otherwise; [upper] wins when [lower] is above it.
  Q clamp({required Q lower, required Q upper}) => max(lower).min(upper);

  /// Whether this measure and [other] differ by at most [tolerance],
  /// whatever their units.
  ///
  /// ```dart
  /// Length.of(value: 1, unit: .mile).isCloseTo(other: Length.meters(1609.3), tolerance: Length.meters(1));
  /// ```
  bool isCloseTo({required Q other, required Q tolerance}) =>
      (baseValue - other.baseValue).abs() <= tolerance.baseValue.abs();

  /// This measure brought to a whole number of [step]s by [rounding],
  /// expressed in the unit of [step].
  ///
  /// Use it for a weight shown to the nearest 100 grams or a distance billed
  /// by the started kilometer. The rounding is exact: 1.15 kilograms to the
  /// nearest 0.1 kilogram, half up, is 1.2 kilograms, where a `double`
  /// division would give 1.1. Throws an [InvalidStepError] unless [step] is
  /// above zero.
  ///
  /// ```dart
  /// Mass.kilograms(2.26).roundTo(step: Mass.kilograms(0.5));    // 2.5 kg
  /// Length.meters(1249).roundTo(step: Length.meters(100));      // 1200 m
  /// Length.meters(1250).roundTo(step: Length.meters(100), rounding: .up); // 1300 m
  /// ```
  Q roundTo({required Q step, RoundingMode rounding = .halfEven}) {
    final size = _stepSize(step);
    final count = stepCount(
      value: inUnit(step.unit),
      step: size,
      rounding: rounding,
    );
    return _ofSteps(count: count, step: step);
  }

  /// This measure shared in proportion to [ratios], each share a whole
  /// number of [step]s, in the unit of [step].
  ///
  /// The shares add up exactly to this measure rounded to [step] by
  /// [rounding], so no gram is lost when a parcel is shared. Throws an
  /// [InvalidStepError] unless [step] is above zero and an
  /// [InvalidMeasureRatiosError] when [ratios] is empty, holds a negative
  /// ratio or adds up to zero.
  ///
  /// ```dart
  /// Mass.kilograms(10).allocate(ratios: [2, 1, 1], step: Mass.grams(1)); // 5000 g, 2500 g, 2500 g
  /// Mass.kilograms(1).allocate(ratios: [1, 1, 1], step: Mass.grams(1));  // 334 g, 333 g, 333 g
  /// ```
  List<Q> allocate({
    required List<int> ratios,
    required Q step,
    RoundingMode rounding = .halfEven,
  }) {
    final size = _stepSize(step);
    final total = stepCount(
      value: inUnit(step.unit),
      step: size,
      rounding: rounding,
    );
    return [
      for (final count in sharesOf(total: total, ratios: ratios))
        _ofSteps(count: count, step: step),
    ];
  }

  /// This measure shared in [parts] equal shares of whole [step]s, which
  /// add up to the measure rounded to [step], as [allocate] shares it.
  ///
  /// Throws an [InvalidMeasurePartsError] when [parts] is less than 1.
  ///
  /// ```dart
  /// Length.meters(10).split(parts: 3, step: Length.centimeters(1)); // 334 cm, 333 cm, 333 cm
  /// ```
  List<Q> split({
    required int parts,
    required Q step,
    RoundingMode rounding = .halfEven,
  }) => allocate(ratios: equalRatios(parts), step: step, rounding: rounding);

  /// A negative number when this measure is less than [other], zero when
  /// they hold the same amount, a positive number otherwise.
  ///
  /// It agrees with `==`: `0 m` and `-0 m` compare as equal.
  @override
  int compareTo(Q other) {
    final left = baseValue;
    final right = other.baseValue;
    if (left < right) return -1;
    return left > right ? 1 : 0;
  }

  @override
  bool operator ==(Object other) => other is Q && other.baseValue == baseValue;

  @override
  int get hashCode => (baseValue + 0.0).hashCode;

  /// The value and the symbol of the unit, such as `1.5 km` or `3 ft`, the
  /// same in every language and meant for logs and tests: a screen writes a
  /// measure with `Format.unit` of `format`.
  @override
  String toString() => '${numberText(value)} ${unit.symbol}';

  /// This measure, typed as its quantity.
  Q get _self => this as Q;

  /// [value] of the unit of this measure, once checked to be finite.
  Q _make(double value) => create(value: finiteValue(value), unit: unit);

  /// [count] steps of [step], in the unit of [step].
  Q _ofSteps({required BigInt count, required Q step}) => create(
    value: finiteValue(stepMultiple(count: count, step: step.value)),
    unit: step.unit,
  );

  /// The value of [step] in its unit, or an [InvalidStepError] unless it is
  /// above zero.
  double _stepSize(Q step) {
    if (!step.isPositive) {
      throw InvalidStepError('$step');
    }
    return step.value;
  }
}
