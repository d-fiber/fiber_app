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
import 'package:fiber_app/src/values/measure/units/area_unit.dart';

/// An area, such as the surface of a room, a plot or a roof, in any [AreaUnit].
///
/// It is a [Quantity], so it adds, compares, rounds to a step and shares like
/// every linear measure of `measure`, and keeps the unit it was given.
/// Equality compares the amount in square meters.
///
/// ```dart
/// Area.hectares(2).inUnit(.squareMeter); // 20000.0
/// Area.of(value: 1, unit: .acre).inUnit(.squareMeter); // 4046.8564224
/// ```
final class Area extends Quantity<Area, AreaUnit> {
  /// No square meters at all.
  static const Area zero = Area._(value: 0, unit: .squareMeter);

  /// Reads a measure from a text that names one of the units.
  static final MeasureReader<Area, AreaUnit> _reader = MeasureReader(
    units: AreaUnit.values,
    build: (value, unit) => Area.of(value: value, unit: unit),
  );

  /// [value] of [unit]: `Area.of(value: 3, unit: AreaUnit.hectare)`.
  ///
  /// Throws a [NonFiniteMeasureError] when [value] is `NaN` or infinite.
  Area.of({required num value, required AreaUnit unit})
    : super(value: finiteValue(value), unit: unit);

  /// [value] square meters.
  Area.squareMeters(num value) : this.of(value: value, unit: .squareMeter);

  /// [value] hectares.
  Area.hectares(num value) : this.of(value: value, unit: .hectare);

  /// [value] square kilometers.
  Area.squareKilometers(num value)
    : this.of(value: value, unit: .squareKilometer);

  /// [value] square feet.
  Area.squareFeet(num value) : this.of(value: value, unit: .squareFoot);

  /// [value] acres.
  Area.acres(num value) : this.of(value: value, unit: .acre);

  /// The sum of [areas], in the unit of the first one, or [zero] when there is
  /// none.
  factory Area.sum(Iterable<Area> areas) => sumOf(measures: areas, zero: zero);

  /// The measure written [text], a number followed by a unit, such as
  /// `120 m²`.
  ///
  /// The number is a plain decimal with a dot, the unit a symbol or a
  /// name of the unit enum, read without regard to case where that stays
  /// clear. Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for any other text.
  factory Area.parse(String text) => _reader.parse(text);

  const Area._({required super.value, required super.unit});

  /// The measure written [text], as [Area.parse] reads it, or `null` when
  /// [text] holds none.
  static Area? tryParse(String text) => _reader.tryParse(text);

  /// The measure in square meters.
  double get squareMeters => inUnit(.squareMeter);

  /// The measure in hectares.
  double get hectares => inUnit(.hectare);

  /// The measure in square kilometers.
  double get squareKilometers => inUnit(.squareKilometer);

  /// The measure in square feet.
  double get squareFeet => inUnit(.squareFoot);

  /// The measure in acres.
  double get acres => inUnit(.acre);

  @override
  Area create({required double value, required AreaUnit unit}) =>
      Area._(value: value, unit: unit);
}
