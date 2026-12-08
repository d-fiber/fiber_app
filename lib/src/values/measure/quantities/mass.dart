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
import 'package:fiber_app/src/values/measure/units/mass_unit.dart';

/// A mass, such as the weight of a parcel, an ingredient or a load, in any
/// [MassUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in kilograms.
///
/// ```dart
/// Mass.kilograms(2.26).roundTo(step: Mass.kilograms(0.5)); // 2.5 kg
/// Mass.of(value: 12, unit: .pound).inUnit(.kilogram); // 5.44310844
/// Mass.kilograms(10).split(parts: 3, step: Mass.grams(1)); // 3334 g, 3333 g, 3333 g
/// ```
final class Mass extends Quantity<Mass, MassUnit> {
  /// No kilograms at all.
  static const Mass zero = Mass._(value: 0, unit: .kilogram);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Mass, MassUnit> _reader = MeasureReader(
    units: MassUnit.values,
    build: (value, unit) => Mass.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Mass.of(value: 3, unit: MassUnit.kilogram)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Mass.of({required num value, required MassUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] grams.
  Mass.grams(num value) : this.of(value: value, unit: .gram);

  /// [value] kilograms.
  Mass.kilograms(num value) : this.of(value: value, unit: .kilogram);

  /// [value] milligrams.
  Mass.milligrams(num value) : this.of(value: value, unit: .milligram);

  /// [value] tonnes.
  Mass.tonnes(num value) : this.of(value: value, unit: .tonne);

  /// [value] ounces.
  Mass.ounces(num value) : this.of(value: value, unit: .ounce);

  /// [value] pounds.
  Mass.pounds(num value) : this.of(value: value, unit: .pound);

  /// The sum of [masses], in the unit of the first one, or [zero] when there is
  /// none.
  factory Mass.sum(Iterable<Mass> masses) =>
      sumOf(measures: masses, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `2.5 kg`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Mass.parse(String text) => _reader.parse(text);

  const Mass._({required super.value, required super.unit});

  /// The measure written [text], as [Mass.parse] reads it, or `null` when
  /// [text] holds none.
  static Mass? tryParse(String text) => _reader.tryParse(text);

  /// The measure in grams.
  double get grams => inUnit(.gram);

  /// The measure in kilograms.
  double get kilograms => inUnit(.kilogram);

  /// The measure in milligrams.
  double get milligrams => inUnit(.milligram);

  /// The measure in tonnes.
  double get tonnes => inUnit(.tonne);

  /// The measure in ounces.
  double get ounces => inUnit(.ounce);

  /// The measure in pounds.
  double get pounds => inUnit(.pound);

  @override
  Mass create({required double value, required MassUnit unit}) =>
      Mass._(value: value, unit: unit);
}
