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

import 'package:fiber_app/src/tooling/format/source/cldr_unit_key.dart';
import 'package:fiber_app/src/tooling/format/source/list_pattern_parts.dart';
import 'package:fiber_app/src/tooling/format/source/plural_patterns.dart';
import 'package:fiber_app/src/tooling/format/source/relative_field.dart';
import 'package:fiber_app/src/tooling/kit_common/json_values.dart';
import 'package:fiber_app/src/values/format/format_style.dart';
import 'package:fiber_app/src/values/format/time/time_unit.dart';
import 'package:fiber_app/src/values/format/units/measure_unit.dart';
import 'package:meta/meta.dart';

/// The data of one CLDR folder the generator writes, such as `pt` or
/// `en-GB`, read from its JSON files once they are downloaded.
///
/// A phrase the folder does not define is absent from its map, so that the
/// generator falls back on another style or on English.
@internal
final class CldrFolder {
  /// The relative times of each unit, in each style the folder defines.
  final Map<TimeUnit, Map<FormatStyle, RelativeField>> relative;

  /// The patterns of each unit, in each style the folder defines.
  final Map<FormatStyle, Map<MeasureUnit, PluralPatterns>> units;

  /// How units are joined, in each style the folder defines.
  final Map<FormatStyle, ListPatternParts> lists;

  /// A folder of [relative] times, [units] and unit [lists].
  const CldrFolder({
    required this.relative,
    required this.units,
    required this.lists,
  });

  /// The `fields` of `dateFields.json`, `units` of `units.json` and
  /// `listPatterns` of `listPatterns.json`.
  factory CldrFolder.fromJson({
    required Map<String, Object?> fields,
    required Map<String, Object?> units,
    required Map<String, Object?> lists,
  }) => CldrFolder(
    relative: {
      for (final unit in TimeUnit.values)
        unit: {
          for (final style in FormatStyle.values)
            if (fields[style == .long
                    ? unit.name
                    : '${unit.name}-${style.name}']
                case final Map<String, Object?> field)
              style: RelativeField.fromJson(field),
        },
    },
    units: {
      for (final style in FormatStyle.values)
        style: {
          for (final unit in MeasureUnit.values)
            if (jsonObjectOf(units[style.name])[unit.cldrKey]
                case final Map<String, Object?> patterns)
              unit: PluralPatterns.fromJson(
                json: patterns,
                prefix: 'unitPattern',
              ),
        },
    },
    lists: {
      for (final style in FormatStyle.values)
        if (lists[style == .long
                ? 'listPattern-type-unit'
                : 'listPattern-type-unit-${style.name}']
            case final Map<String, Object?> pattern)
          style: ListPatternParts.fromJson(pattern),
    },
  );
}
