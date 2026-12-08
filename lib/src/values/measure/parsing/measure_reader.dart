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
import 'package:fiber_app/src/values/measure/parsing/parse_outcome.dart';
import 'package:fiber_app/src/values/measure/parsing/unit_lookup.dart';
import 'package:fiber_app/src/values/measure/units/named_unit.dart';
import 'package:meta/meta.dart';

/// A function that builds a measure of [value] in [unit], such as the
/// constructor `Length.of`.
typedef MeasureBuilder<M, U extends NamedUnit> = M Function(
  double value,
  U unit,
);

/// Reads the measures of one quantity from texts such as `12.5 km`.
///
/// Each quantity keeps one, so every quantity reads a text the same way.
///
/// ```dart
/// static final MeasureReader<Mass, MassUnit> _reader = MeasureReader(
///   units: MassUnit.values,
///   build: (value, unit) => Mass.of(value: value, unit: unit),
/// );
/// ```
@internal
final class MeasureReader<M, U extends NamedUnit> {
  /// The units of the quantity, found by the text that names them.
  final UnitLookup<U> _units;

  /// Builds the measure a text holds.
  final MeasureBuilder<M, U> _build;

  /// A reader of the units [units], every value of one unit enum, that
  /// builds each measure it reads with the given builder.
  MeasureReader({required List<U> units, required this._build})
    : _units = UnitLookup(units);

  /// The measure written [text].
  ///
  /// Throws a [MalformedMeasureError], an [UnknownUnitError] or a
  /// [NonFiniteMeasureError] for a text that holds none, and any error of
  /// the builder for a measure the quantity refuses.
  M parse(String text) => switch (read(text)) {
    ParsedMeasure(:final value, :final unit) => _build(value, unit),
    ParseFailure(:final error) => throw error,
  };

  /// The measure written [text], or `null` when [text] holds none.
  ///
  /// A quantity whose builder may refuse a measure, such as a temperature
  /// below absolute zero, reads its text with [read] instead.
  M? tryParse(String text) => switch (read(text)) {
    ParsedMeasure(:final value, :final unit) => _build(value, unit),
    ParseFailure() => null,
  };

  /// What [text] holds: a number and one of the units, or why it holds
  /// none.
  ParseOutcome<U> read(String text) =>
      ParseOutcome.read(text: text, units: _units);
}
