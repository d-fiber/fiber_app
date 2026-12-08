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

import 'package:fiber_app/src/tooling/format/source/cldr_folder.dart';
import 'package:fiber_app/src/tooling/format/source/list_pattern_parts.dart';
import 'package:fiber_app/src/tooling/format/source/plural_patterns.dart';
import 'package:fiber_app/src/tooling/format/source/relative_field.dart';
import 'package:fiber_app/src/tooling/format/writing/constant_kind.dart';
import 'package:fiber_app/src/tooling/format/writing/dart_literal.dart';
import 'package:fiber_app/src/tooling/format/writing/shared_constants.dart';
import 'package:fiber_app/src/values/format/cldr/plural_category.dart';
import 'package:fiber_app/src/values/format/format_style.dart';
import 'package:fiber_app/src/values/format/time/time_unit.dart';
import 'package:fiber_app/src/values/format/units/measure_unit.dart';
import 'package:meta/meta.dart';

/// Writes the relative times, the unit words and the unit lists of one
/// locale as Dart expressions, each value interned in [constants].
///
/// A phrase the folder of the locale leaves out comes from the previous
/// style when there is one, else from English, so every locale has every
/// phrase in every style.
@internal
final class LocaleDataWriter {
  /// Where every value is interned.
  final SharedConstants constants;

  /// A writer that interns every value it builds in [constants].
  const LocaleDataWriter(this.constants);

  /// The `RelativeTimeData` of [folder], [english] filling its gaps.
  String relativeTimeData({
    required CldrFolder folder,
    required CldrFolder english,
  }) {
    final fields = StringBuffer();
    for (final unit in TimeUnit.values) {
      fields.write(
        '${unit.name}: ${_relativeStyles(unit: unit, folder: folder, english: english)}, ',
      );
    }
    return constants.intern(
      kind: .relativeTimeData,
      expression: 'RelativeTimeData($fields)',
    );
  }

  /// The `UnitData` of [folder], [english] filling its gaps.
  String unitData({required CldrFolder folder, required CldrFolder english}) {
    final fields = StringBuffer();
    for (final unit in MeasureUnit.values) {
      final byStyle = <String>[];
      for (final style in FormatStyle.values) {
        final patterns =
            folder.units[style]?[unit] ?? english.units[style]?[unit];
        final previous = byStyle.isEmpty ? null : byStyle.last;
        byStyle.add(
          patterns == null
              ? previous ?? _pluralForms(PluralPatterns.empty)
              : _pluralForms(patterns),
        );
      }
      fields.write(
        '${unit.name}: ${_byStyle(kind: .pluralFormsByStyle, byStyle: byStyle)}, ',
      );
    }
    return constants.intern(kind: .unitData, expression: 'UnitData($fields)');
  }

  /// The unit `ListPattern` of [folder] in every style, [english] filling
  /// its gaps.
  String unitLists({required CldrFolder folder, required CldrFolder english}) {
    final byStyle = <String>[];
    for (final style in FormatStyle.values) {
      final pattern = folder.lists[style] ?? english.lists[style];
      final previous = byStyle.isEmpty ? null : byStyle.last;
      byStyle.add(
        pattern == null && previous != null
            ? previous
            : _listPattern(pattern ?? ListPatternParts.empty),
      );
    }
    return _byStyle(kind: .listPatternByStyle, byStyle: byStyle);
  }

  /// The relative times of [unit] in every style.
  String _relativeStyles({
    required TimeUnit unit,
    required CldrFolder folder,
    required CldrFolder english,
  }) {
    final byStyle = <String>[];
    for (final style in FormatStyle.values) {
      final field =
          folder.relative[unit]?[style] ?? english.relative[unit]?[style];
      final previous = byStyle.isEmpty ? null : byStyle.last;
      final expression = field == null
          ? previous ??
                _relativeUnit(
                  english.relative[unit]?[FormatStyle.long] ??
                      RelativeField.empty,
                )
          : _relativeUnit(field);
      byStyle.add(expression);
    }
    return _byStyle(kind: .relativeUnitByStyle, byStyle: byStyle);
  }

  /// The `RelativeUnit` of [field].
  String _relativeUnit(RelativeField field) {
    final future = _pluralForms(field.future);
    final past = _pluralForms(field.past);
    final phrases = StringBuffer();
    for (final MapEntry(key: offset, value: phrase) in field.phrases.entries) {
      phrases.write(', ${offset.name}: ${dartLiteral(phrase)}');
    }
    return constants.intern(
      kind: .relativeUnit,
      expression: 'RelativeUnit(future: $future, past: $past$phrases)',
    );
  }

  /// The `ListPattern` of [pattern].
  String _listPattern(ListPatternParts pattern) => constants.intern(
    kind: .listPattern,
    expression:
        'ListPattern(two: ${dartLiteral(pattern.two)}, '
        'start: ${dartLiteral(pattern.start)}, '
        'middle: ${dartLiteral(pattern.middle)}, '
        'end: ${dartLiteral(pattern.end)})',
  );

  /// The `PluralForms` of [patterns], leaving out a category equal to the
  /// other one.
  String _pluralForms(PluralPatterns patterns) {
    final byCategory = patterns.byCategory;
    final other = byCategory[PluralCategory.other];
    final arguments = ['other: ${dartLiteral(other ?? '{0}')}'];
    for (final category in PluralCategory.values) {
      final value = byCategory[category];
      if (category == .other || value == null || value == other) continue;
      arguments.add('${category.name}: ${dartLiteral(value)}');
    }
    return constants.intern(
      kind: .pluralForms,
      expression: 'PluralForms(${arguments.join(', ')})',
    );
  }

  /// A `ByStyle` of the three values [byStyle] lists in the order of
  /// [FormatStyle], dropping a short equal to the long and a narrow equal
  /// to the short.
  String _byStyle({required ConstantKind kind, required List<String> byStyle}) {
    final long = byStyle[FormatStyle.long.index];
    final short = byStyle[FormatStyle.short.index];
    final narrow = byStyle[FormatStyle.narrow.index];
    final arguments = StringBuffer('long: $long');
    if (short != long) {
      arguments.write(', short: $short');
    }
    if (narrow != short) {
      arguments.write(', narrow: $narrow');
    }
    return constants.intern(kind: kind, expression: 'ByStyle($arguments)');
  }
}
