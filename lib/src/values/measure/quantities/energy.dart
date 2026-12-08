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
import 'package:fiber_app/src/values/measure/units/energy_unit.dart';

/// An energy, such as the consumption of a device, a charge or the calories of
/// a meal, in any [EnergyUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in joules.
///
/// ```dart
/// Energy.kilowattHours(1).inUnit(.megajoule); // 3.6
/// Energy.kilocalories(250).inUnit(.kilojoule); // 1046.0
/// ```
final class Energy extends Quantity<Energy, EnergyUnit> {
  /// No joules at all.
  static const Energy zero = Energy._(value: 0, unit: .joule);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Energy, EnergyUnit> _reader = MeasureReader(
    units: EnergyUnit.values,
    build: (value, unit) => Energy.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Energy.of(value: 3, unit: EnergyUnit.kilojoule)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Energy.of({required num value, required EnergyUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] joules.
  Energy.joules(num value) : this.of(value: value, unit: .joule);

  /// [value] kilojoules.
  Energy.kilojoules(num value) : this.of(value: value, unit: .kilojoule);

  /// [value] kilowatt hours.
  Energy.kilowattHours(num value) : this.of(value: value, unit: .kilowattHour);

  /// [value] kilocalories.
  Energy.kilocalories(num value) : this.of(value: value, unit: .kilocalorie);

  /// The sum of [energies], in the unit of the first one, or [zero] when there is
  /// none.
  factory Energy.sum(Iterable<Energy> energies) =>
      sumOf(measures: energies, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `12 kWh`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Energy.parse(String text) => _reader.parse(text);

  const Energy._({required super.value, required super.unit});

  /// The measure written [text], as [Energy.parse] reads it, or `null` when
  /// [text] holds none.
  static Energy? tryParse(String text) => _reader.tryParse(text);

  /// The measure in joules.
  double get joules => inUnit(.joule);

  /// The measure in kilojoules.
  double get kilojoules => inUnit(.kilojoule);

  /// The measure in kilowatt hours.
  double get kilowattHours => inUnit(.kilowattHour);

  /// The measure in kilocalories.
  double get kilocalories => inUnit(.kilocalorie);

  @override
  Energy create({required double value, required EnergyUnit unit}) =>
      Energy._(value: value, unit: unit);
}
