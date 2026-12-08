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
import 'package:fiber_app/src/values/measure/units/volume_unit.dart';

/// A volume, such as the content of a tank, a bottle or a parcel, in any
/// [VolumeUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in liters.
///
/// ```dart
/// Volume.liters(1.5).inUnit(.milliliter); // 1500.0
/// Volume.of(value: 1, unit: .gallonUs).inUnit(.liter); // 3.785411784
/// Volume.of(value: 1, unit: .gallonImperial).inUnit(.liter); // 4.54609
/// ```
final class Volume extends Quantity<Volume, VolumeUnit> {
  /// No liters at all.
  static const Volume zero = Volume._(value: 0, unit: .liter);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Volume, VolumeUnit> _reader = MeasureReader(
    units: VolumeUnit.values,
    build: (value, unit) => Volume.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Volume.of(value: 3, unit: VolumeUnit.milliliter)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Volume.of({required num value, required VolumeUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] liters.
  Volume.liters(num value) : this.of(value: value, unit: .liter);

  /// [value] milliliters.
  Volume.milliliters(num value) : this.of(value: value, unit: .milliliter);

  /// [value] cubic meters.
  Volume.cubicMeters(num value) : this.of(value: value, unit: .cubicMeter);

  /// The sum of [volumes], in the unit of the first one, or [zero] when there is
  /// none.
  factory Volume.sum(Iterable<Volume> volumes) =>
      sumOf(measures: volumes, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `1.5 L`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Volume.parse(String text) => _reader.parse(text);

  const Volume._({required super.value, required super.unit});

  /// The measure written [text], as [Volume.parse] reads it, or `null` when
  /// [text] holds none.
  static Volume? tryParse(String text) => _reader.tryParse(text);

  /// The measure in liters.
  double get liters => inUnit(.liter);

  /// The measure in milliliters.
  double get milliliters => inUnit(.milliliter);

  /// The measure in cubic meters.
  double get cubicMeters => inUnit(.cubicMeter);

  @override
  Volume create({required double value, required VolumeUnit unit}) =>
      Volume._(value: value, unit: unit);
}
