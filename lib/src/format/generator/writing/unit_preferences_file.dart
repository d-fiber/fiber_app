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

import 'package:fiber_app/src/format/generator/cldr_data_exception.dart';
import 'package:fiber_app/src/format/generator/source/cldr_unit_key.dart';
import 'package:fiber_app/src/format/generator/writing/region_preference.dart';
import 'package:fiber_app/src/format/units/measure_unit.dart';
import 'package:fiber_app/src/kit_common/generator/generated_header.dart';
import 'package:fiber_app/src/kit_common/generator/json_values.dart';
import 'package:meta/meta.dart';

/// The content of `unit_preferences.g.dart`: one set of regions for each
/// [RegionPreference], read from the unit preferences of CLDR.
///
/// A region takes the first unit of its preferences that [MeasureUnit] has,
/// such as the pound after the ton it lacks; a region CLDR does not list
/// takes the preferences of the world, `001`, which must stay out of every
/// set.
@internal
final class UnitPreferencesFile {
  /// The preferences of each quantity, then of each usage, then of each
  /// region.
  final Map<String, Object?> preferences;

  /// The release of CLDR, such as `49.0.0`.
  final String cldrVersion;

  /// Every [MeasureUnit] by its CLDR key.
  static final Map<String, MeasureUnit> _unitsByKey = {
    for (final unit in MeasureUnit.values) unit.cldrKey: unit,
  };

  /// The region code of the whole world.
  static const String _world = '001';

  /// The file of the `unitPreferenceData` of CLDR [preferences], whose
  /// release [cldrVersion] the comments name.
  const UnitPreferencesFile({
    required this.preferences,
    required this.cldrVersion,
  });

  /// The Dart source of the file, before `dart format`.
  ///
  /// Throws a [CldrDataException] when a region prefers no unit
  /// [MeasureUnit] has, or when the world would land in a set.
  String render() {
    final file = StringBuffer()
      ..write(generatedHeader)
      ..writeln();
    for (final preference in RegionPreference.values) {
      final regions = _regionsOf(preference);
      final list = regions.map((region) => "'$region'").join(', ');
      final units = preference.units.map((unit) => '`${unit.name}`');
      file
        ..writeln(
          '/// The regions whose ${preference.measures} Unicode CLDR '
          '$cldrVersion writes in ${units.join(' or ')},',
        )
        ..writeln(
          '/// from the `${preference.usage}` usage of its '
          '`${preference.category}` unit preferences.',
        )
        ..writeln('const Set<String> ${preference.constant} = {$list};')
        ..writeln();
    }
    return file.toString();
  }

  /// The regions in the set of [preference], sorted.
  List<String> _regionsOf(RegionPreference preference) {
    final byRegion = jsonObjectOf(
      jsonObjectOf(preferences[preference.category])[preference.usage],
    );
    final regions = <String>[];
    for (final region in byRegion.keys.toList()..sort()) {
      final unit = _firstKnownUnit(
        units: byRegion[region],
        category: preference.category,
      );
      if (unit == null) {
        throw CldrDataException(
          problem: .unitMissing,
          detail: '${preference.category} ${preference.usage} of $region',
        );
      }
      if (preference.units.contains(unit)) {
        regions.add(region);
      }
    }
    if (regions.contains(_world)) {
      throw CldrDataException(
        problem: .worldInRegionSet,
        detail: preference.constant,
      );
    }
    return regions;
  }

  /// The first unit of the [category] in the preferences [units] of one
  /// region that [MeasureUnit] has.
  static MeasureUnit? _firstKnownUnit({
    required Object? units,
    required String category,
  }) {
    for (final item in jsonArrayOf(units)) {
      final unit = _unitsByKey['$category-${jsonObjectOf(item)['unit']}'];
      if (unit != null) return unit;
    }
    return null;
  }
}
