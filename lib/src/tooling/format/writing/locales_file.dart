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

import 'package:fiber_app/src/tooling/format/locales/locale_resolution.dart';
import 'package:fiber_app/src/tooling/format/source/cldr_folder.dart';
import 'package:fiber_app/src/tooling/format/writing/locale_data_writer.dart';
import 'package:fiber_app/src/tooling/format/writing/plural_rule_compiler.dart';
import 'package:fiber_app/src/tooling/format/writing/shared_constants.dart';
import 'package:fiber_app/src/tooling/kit_common/generated_header.dart';
import 'package:meta/meta.dart';

/// The content of `cldr_locales.g.dart`: one `CldrLocaleData` for each
/// intl locale, the values they share, and their plural rules.
@internal
final class LocalesFile {
  /// The CLDR folder of each intl locale, in the order of the map.
  final List<LocaleResolution> resolutions;

  /// The data of each folder that downloaded.
  final Map<String, CldrFolder> folders;

  /// The data of English, which fills what a folder leaves out.
  final CldrFolder english;

  /// The compiler of the plural rules of every locale.
  final PluralRuleCompiler plurals;

  /// The locales whose folder CLDR lacks, written with the English data.
  final List<String> englishFallbacks = [];

  /// The values shared by several locales.
  final SharedConstants constants = SharedConstants();

  /// The file of the locales [resolutions] chose a folder for, read from
  /// [folders], [english] standing in for a missing folder, with the plural
  /// rules [plurals] compiles.
  LocalesFile({
    required this.resolutions,
    required this.folders,
    required this.english,
    required this.plurals,
  });

  /// The Dart source of the file, before `dart format`.
  String render() {
    final writer = LocaleDataWriter(constants);
    final entries = StringBuffer();
    for (final resolution in resolutions) {
      entries.writeln(_entry(resolution: resolution, writer: writer));
    }
    return (StringBuffer()
          ..write(generatedHeader)
          ..writeln()
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/by_style.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/cldr_locale_data.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/list_pattern.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/plural_category.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/plural_forms.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/plural_operands.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/relative_time_data.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/relative_unit.dart';",
          )
          ..writeln(
            "import 'package:fiber_app/src/values/format/cldr/unit_data.dart';",
          )
          ..writeln()
          ..writeln(
            '/// The CLDR data of each locale intl formats dates in, by its '
            'intl name.',
          )
          ..write(
            constants.render(
              'const Map<String, CldrLocaleData> cldrLocales = {\n$entries};',
            ),
          )
          ..writeln()
          ..write(plurals.render()))
        .toString();
  }

  /// The entry of the map for [resolution], without its line break.
  String _entry({
    required LocaleResolution resolution,
    required LocaleDataWriter writer,
  }) {
    final folder = resolution.folder;
    final data = folder == null ? null : folders[folder];
    if (data == null) {
      englishFallbacks.add(resolution.locale);
    }
    final region = resolution.region;
    final arguments = [
      "locale: '${resolution.locale}'",
      "source: '${data == null ? 'en' : folder}'",
      if (region != null) "region: '$region'",
      'relative: ${writer.relativeTimeData(folder: data ?? english, english: english)}',
      'units: ${writer.unitData(folder: data ?? english, english: english)}',
      'unitLists: ${writer.unitLists(folder: data ?? english, english: english)}',
      'pluralRule: ${plurals.nameFor(resolution.locale)}',
    ];
    return "  '${resolution.locale}': CldrLocaleData(${arguments.join(', ')}),";
  }
}
