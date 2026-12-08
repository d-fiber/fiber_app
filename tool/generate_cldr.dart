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

/// Downloads the Unicode CLDR data the helpers of format need and writes it
/// as Dart under `lib/src/values/format/cldr/`.
///
/// Run it from `fiber/app` with `dart run tool/generate_cldr.dart`. It
/// reads the locales intl formats dates in, finds the CLDR folder of each,
/// downloads its date fields, units and list patterns from the release
/// `cldrVersion` of the `cldr-json` repository, and writes
/// `cldr_locales.g.dart` with one `CldrLocaleData` per locale, along with
/// the plural rules of its language compiled into Dart functions. It writes
/// the regions that measure in imperial units, read from the unit
/// preferences of CLDR, into `unit_preferences.g.dart`. Equal values are
/// written once and shared, so a regional locale costs little more than its
/// language. The `Currency` enum of money comes from
/// `tool/generate_currencies.dart`, on the same release.
///
/// This file only downloads, writes and reports; turning the CLDR data into
/// Dart lives in `lib/src/tooling/format/`, which runs here and never in
/// an app, and the download of the release in
/// `lib/src/tooling/kit_common/`.
///
/// It prints the locales that use the data of their language for want of
/// their own, the ones that fall back to English, the ones without plural
/// rules, and the size of each file.
library;

import 'dart:async';
import 'dart:io';

import 'package:fiber_app/src/tooling/format/cldr_data_exception.dart';
import 'package:fiber_app/src/tooling/format/locales/locale_resolution.dart';
import 'package:fiber_app/src/tooling/format/locales/locale_resolver.dart';
import 'package:fiber_app/src/tooling/format/source/cldr_folder.dart';
import 'package:fiber_app/src/tooling/format/writing/locales_file.dart';
import 'package:fiber_app/src/tooling/format/writing/plural_rule_compiler.dart';
import 'package:fiber_app/src/tooling/format/writing/unit_preferences_file.dart';
import 'package:fiber_app/src/tooling/kit_common/cldr_source.dart';
import 'package:fiber_app/src/tooling/kit_common/generated_files.dart';
import 'package:fiber_app/src/tooling/kit_common/json_values.dart';
import 'package:intl/date_symbol_data_local.dart';

/// The file of the locales, from the folder of `fiber_app`.
const String _localesPath = 'lib/src/values/format/cldr/cldr_locales.g.dart';

/// The file of the unit preferences, from the folder of `fiber_app`.
const String _preferencesPath =
    'lib/src/values/format/cldr/unit_preferences.g.dart';

/// How many CLDR folders download at once.
const int _foldersAtOnce = 12;

Future<void> main() async {
  await initializeDateFormatting();
  final source = CldrSource(connections: _foldersAtOnce);
  try {
    await _Generator(_CldrDownloads(source)).run();
  } finally {
    source.close();
  }
}

/// The run of the generator: it downloads the CLDR files, writes the
/// generated files, formats them and prints the report.
final class _Generator {
  final _CldrDownloads _downloads;

  _Generator(this._downloads);

  Future<void> run() async {
    final source = _downloads.source;
    final resolver = LocaleResolver(
      available: await source.availableLocales(),
      likely: await source.likelySubtags(),
    );
    final locales = dateTimeSymbolMap().keys.toList()..sort();
    final resolutions = [
      for (final locale in locales) resolver.resolve(locale),
    ];
    final folderNames = {
      for (final resolution in resolutions) ?resolution.folder,
      'en',
    };
    final folders = await _downloads.folders(folderNames.toList()..sort());
    final english =
        folders['en'] ??
        (throw const CldrDataException(problem: .englishMissing, detail: 'en'));
    final localesFile = LocalesFile(
      resolutions: resolutions,
      folders: folders,
      english: english,
      plurals: PluralRuleCompiler(await _downloads.pluralRules()),
    );
    File(_localesPath).writeAsStringSync(localesFile.render());
    File(_preferencesPath).writeAsStringSync(
      UnitPreferencesFile(
        preferences: await _downloads.unitPreferences(),
        cldrVersion: cldrVersion,
      ).render(),
    );

    const paths = [_localesPath, _preferencesPath];
    await formatGeneratedFiles(paths);
    _report(localesFile);
    printGeneratedSizes(paths);
  }

  /// Prints what the run wrote and what it had to approximate.
  void _report(LocalesFile locales) {
    final resolutions = locales.resolutions;
    final plurals = locales.plurals;
    final approximate = [
      for (final resolution in resolutions)
        if (resolution case LocaleResolution(
          isApproximate: true,
          :final String folder,
        ))
          '${resolution.locale} ($folder)',
    ];
    stdout
      ..writeln('${resolutions.length} locales.')
      ..writeln('${locales.constants.sharedCount} shared constants.')
      ..writeln('${plurals.count} sets of plural rules.')
      ..writeln('Without plural rules: ${_listOrNone(plurals.withoutRules)}.')
      ..writeln('On the data of their language: ${_listOrNone(approximate)}.')
      ..writeln('On English: ${_listOrNone(locales.englishFallbacks)}.');
  }

  /// [items] joined by commas, or `none`.
  static String _listOrNone(List<String> items) =>
      items.isEmpty ? 'none' : items.join(', ');
}

/// The CLDR files only format reads, downloaded through [source].
final class _CldrDownloads {
  /// The release the files are downloaded from.
  final CldrSource source;

  _CldrDownloads(this.source);

  /// The cardinal plural rules of each CLDR language.
  Future<Map<String, Object?>> pluralRules() async {
    final json = await source.fetch('cldr-core/supplemental/plurals.json');
    return jsonObjectOf(
      jsonObjectOf(json['supplemental'])['plurals-type-cardinal'],
    );
  }

  /// The unit preferences of each quantity, usage and region.
  Future<Map<String, Object?>> unitPreferences() async {
    final json = await source.fetch(
      'cldr-core/supplemental/unitPreferenceData.json',
    );
    return jsonObjectOf(
      jsonObjectOf(json['supplemental'])['unitPreferenceData'],
    );
  }

  /// The data of each of [names] that downloads, a few folders at once.
  Future<Map<String, CldrFolder>> folders(List<String> names) async {
    final result = <String, CldrFolder>{};
    for (var start = 0; start < names.length; start += _foldersAtOnce) {
      final batch = names.skip(start).take(_foldersAtOnce).toList();
      final downloads = await Future.wait([
        for (final name in batch) _folder(name),
      ]);
      for (var index = 0; index < batch.length; index++) {
        if (downloads[index] case final CldrFolder folder) {
          result[batch[index]] = folder;
        }
      }
    }
    return result;
  }

  /// The data of the folder [name], or `null`, reported on the error
  /// output, when one of its files does not download.
  Future<CldrFolder?> _folder(String name) async {
    try {
      final fields = await source.fetch(
        'cldr-dates-full/main/$name/dateFields.json',
      );
      final units = await source.fetch('cldr-units-full/main/$name/units.json');
      final lists = await source.fetch(
        'cldr-misc-full/main/$name/listPatterns.json',
      );
      return CldrFolder.fromJson(
        fields: jsonObjectOf(
          jsonObjectOf(_mainOf(json: fields, name: name)['dates'])['fields'],
        ),
        units: jsonObjectOf(_mainOf(json: units, name: name)['units']),
        lists: jsonObjectOf(_mainOf(json: lists, name: name)['listPatterns']),
      );
    } on Exception catch (error) {
      stderr.writeln('No CLDR data for $name: $error');
      return null;
    }
  }

  /// The `main` object of the folder [name] in [json].
  static Map<String, Object?> _mainOf({
    required Map<String, Object?> json,
    required String name,
  }) => jsonObjectOf(jsonObjectOf(json['main'])[name]);
}
