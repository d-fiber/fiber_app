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

import 'package:fiber_app/src/tooling/data/cldr/json_values.dart';
import 'package:fiber_app/src/tooling/data/money/model/currency_entry.dart';
import 'package:fiber_app/src/tooling/data/money/reading/legal_tenders.dart';
import 'package:fiber_app/src/tooling/data/money/writing/currency_templates.dart';
import 'package:fiber_app/src/tooling/shared/code/generated_header.dart';
import 'package:meta/meta.dart';

/// The content of `currency.g.dart` of `money`: the `Currency` enum of every
/// currency a region uses today as legal tender, and the currency of each
/// region.
@internal
final class CurrencyFile {
  /// The fractions of each currency and the currencies of each region.
  final Map<String, Object?> currencyData;

  /// The English name of each currency, by its code.
  final Map<String, Object?> names;

  /// The likely full tag of each tag, such as `pt` to `pt-Latn-BR`.
  final Map<String, String> likely;

  /// The CLDR locales with data of their own, such as `pt-BR`: only their
  /// languages get a likely country, which keeps the file small.
  final List<String> available;
  int _count = 0;

  /// A language alone, such as `pt`, or with its script, such as `zh-Hant`.
  static final RegExp _languageKey = RegExp(r'^[a-z]{2,3}(-[A-Z][a-z]{3})?$');

  /// A country of a full tag, such as `BR` in `pt-Latn-BR`.
  static final RegExp _country = RegExp(r'^[A-Z]{2}$');

  /// The file of the `currencyData` of CLDR [currencyData], each currency
  /// named in its comment by the English [names] of `currencies.json`, with
  /// the most likely country of each language read from the [likely]
  /// subtags, for the languages of the [available] locales.
  CurrencyFile({required this.currencyData, required this.names, required this.likely, required this.available});

  /// How many currencies the enum declares, once [render] ran.
  int get count => _count;

  /// The Dart source of the file, before `dart format`.
  String render() {
    final tenders = LegalTenders.of(currencyData);
    final entries = [for (final code in tenders.codes) _entryOf(code)];
    _count = entries.length;
    final file = StringBuffer()
      ..write(generatedHeader)
      ..writeln()
      ..write(CurrencyTemplates.imports)
      ..writeln()
      ..write(CurrencyTemplates.enumHead);
    _writeValues(file: file, entries: entries);
    file
      ..write(CurrencyTemplates.enumTail)
      ..write(CurrencyTemplates.localeMembers)
      ..writeln('}')
      ..writeln();
    _writeRegionCurrencies(file: file, byRegion: tenders.byRegion);
    _writeLanguageRegions(file: file, byRegion: tenders.byRegion);
    return file.toString();
  }

  /// Writes a value of the enum per currency of [entries], each after its
  /// comment, the last one ending the values with `;`.
  static void _writeValues({required StringBuffer file, required List<CurrencyEntry> entries}) {
    for (var index = 0; index < entries.length; index++) {
      final entry = entries[index];
      final decimals = entry.digits == 1 ? 'decimal' : 'decimals';
      final separator = index == entries.length - 1 ? ';' : ',';
      file
        ..writeln(
          '  /// The ${entry.name} (${entry.code}), '
          '${entry.digits} $decimals.',
        )
        ..writeln(
          "  ${entry.valueName}(code: '${entry.code}', digits: ${entry.digits})"
          '$separator',
        )
        ..writeln();
    }
  }

  /// Writes the currency of each region of [byRegion].
  static void _writeRegionCurrencies({required StringBuffer file, required Map<String, String> byRegion}) {
    file.writeln('const Map<String, Currency> _regionCurrencies = {');
    for (final MapEntry(key: region, value: code) in byRegion.entries) {
      file.writeln("  '$region': Currency.${CurrencyEntry.valueNameOf(code)},");
    }
    file.writeln('};');
  }

  /// Writes the most likely country of each language, and of each language
  /// with its script, kept only when that country has a currency of its
  /// own in [byRegion].
  void _writeLanguageRegions({required StringBuffer file, required Map<String, String> byRegion}) {
    final languages = [for (final locale in available) locale.split('-').first];
    file
      ..writeln()
      ..writeln('const Map<String, String> _languageRegions = {');
    for (final key in likely.keys.toList()..sort()) {
      if (key.startsWith('und') || !_languageKey.hasMatch(key)) continue;
      if (!languages.contains(key.split('-').first)) continue;
      final region = (likely[key] ?? '').split('-').last;
      if (!_country.hasMatch(region)) continue;
      if (!byRegion.containsKey(region)) continue;
      file.writeln("  '$key': '$region',");
    }
    file.writeln('};');
  }

  /// The currency of [code] as the enum declares it.
  CurrencyEntry _entryOf(String code) {
    final fractions = jsonObjectOf(currencyData['fractions']);
    final defaultDigits = int.parse(jsonObjectOf(fractions['DEFAULT'])['_digits'].toString());
    return CurrencyEntry(
      code: code,
      digits: int.tryParse('${jsonObjectOf(fractions[code])['_digits']}') ?? defaultDigits,
      name: jsonObjectOf(names[code])['displayName']?.toString() ?? code,
    );
  }
}
