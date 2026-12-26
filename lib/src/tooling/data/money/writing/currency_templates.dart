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

import 'package:meta/meta.dart';

/// The parts of `currency.g.dart` that are the same whatever the data of
/// CLDR: the imports, the comment of the enum, and its members.
///
/// `CurrencyFile` writes the values of the enum and the maps of the regions
/// between them.
@internal
abstract final class CurrencyTemplates {
  /// The imports of the file, after its header.
  static const String imports =
      "import 'package:fiber_app/src/values/kit_common/language/tagged_language.dart';\n"
      "import 'package:fiber_app/src/values/money/currency/currency_locale.dart';\n";

  /// The comment and the first line of the enum.
  static const String enumHead =
      '/// A currency in use today, one value for each ISO 4217 code that a '
      'region\n'
      '/// uses as legal tender, with the number of decimals its prices show.\n'
      '///\n'
      '/// Use it wherever a price or an amount needs its currency: a typo in '
      'a code\n'
      '/// does not compile, and each value knows how many decimals to show.\n'
      '///\n'
      '/// ```dart\n'
      '/// Currency.eur.code;          // EUR\n'
      '/// Currency.jpy.digits;        // 0\n'
      "/// Currency.ofRegion('CH');    // Currency.chf\n"
      "/// Currency.ofCode('usd');     // Currency.usd\n"
      '/// Currency.current;           // the currency of the user, Currency.eur in France\n'
      '/// Currency.languageOf(Language.frCH); // Currency.chf\n'
      '/// ```\n'
      'enum Currency {\n';

  /// The members that find the currency of the user and of a language.
  static const String localeMembers = '''
  /// The currency of the user: the one of the region of the device, such as
  /// the Swiss franc in Switzerland, else the one of the country of the
  /// language of the app, else the euro.
  ///
  /// The region comes first, since a French user who reads the app in
  /// English still pays in euros. Use it as the currency of the prices a
  /// screen asks the user to type, or of a total with no currency of its own:
  ///
  /// ```dart
  /// final total = Money.parse(text: input, currency: Currency.current);
  /// ```
  ///
  /// The `S.delegate` of strings ties it to the region of the device and
  /// the language of the app, and the `runApp` of fiber_app to the locale of
  /// the device until then. Without either, it reads the locale of the
  /// system.
  static Currency get current =>
      ofRegion(CurrencyLocale.region() ?? '') ??
      _ofTag(CurrencyLocale.language());

  /// The currency of the country of [language], whatever the device says:
  /// the euro for `fr`, the Swiss franc for `fr-CH`, the dollar for `en`.
  ///
  /// A language without a country takes its most likely one, `FR` for `fr`.
  /// One that names an area, as `es-419` names Latin America, gives the
  /// euro, as `Format.currency` does.
  ///
  /// ```dart
  /// Currency.languageOf(Language.fr);   // Currency.eur
  /// Currency.languageOf(Language.ptBR); // Currency.brl
  /// ```
  static Currency languageOf(TaggedLanguage language) => _ofTag(language.tag);

  /// Ties [current] to [region], the region of the device such as `FR` or
  /// `null`, and to [language], the tag of the language of the app such as
  /// `fr` or `pt-BR`.
  ///
  /// Both are asked again at each read of [current], so a change of region
  /// or of language needs nothing more. The `S.delegate` of strings and
  /// the `runApp` of fiber_app already call it; a test calls it to pin the
  /// currency:
  ///
  /// ```dart
  /// Currency.useLocale(region: () => 'CH', language: () => 'fr');
  /// Currency.current; // Currency.chf
  /// ```
  static void useLocale({
    required String? Function() region,
    required String Function() language,
  }) {
    CurrencyLocale.region = region;
    CurrencyLocale.language = language;
  }

  /// The currency of the country of [tag], else the euro.
  static Currency _ofTag(String tag) =>
      ofRegion(CurrencyLocale.regionOf(tag: tag, likely: _languageRegions) ?? '') ??
      eur;

''';

  /// The members of the enum after its values, and its closing brace.
  static const String enumTail =
      '  const Currency({required this.code, required this.digits});\n'
      '\n'
      '  /// The ISO 4217 code: `EUR`, `USD`.\n'
      '  final String code;\n'
      '\n'
      '  /// The number of decimals a price in this currency shows: 2 for the '
      'euro, 0 for the yen.\n'
      '  final int digits;\n'
      '\n'
      '  /// The currency of [region], an ISO 3166 code such as `FR` or `br`, '
      '`null` for a region\n'
      '  /// with no currency of its own.\n'
      '  static Currency? ofRegion(String region) => '
      '_regionCurrencies[region.toUpperCase()];\n'
      '\n'
      '  /// The currency of the ISO 4217 [code], in any case, `null` when no '
      'region uses it today.\n'
      '  static Currency? ofCode(String code) => '
      '_byCode[code.toUpperCase()];\n'
      '\n'
      '  /// Every currency by its ISO 4217 code.\n'
      '  static final Map<String, Currency> _byCode = {\n'
      '    for (final currency in values) currency.code: currency,\n'
      '  };\n'
      '\n';
}
