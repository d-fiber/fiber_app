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

/// A language tag read the way the app may hand it over, and the closest
/// locale of a list that has it.
///
/// A device, a settings screen or a string table gives the same language
/// as `pt-BR`, `pt_BR`, `PT_br`, ` pt-BR `, `pt_BR.UTF-8` or
/// `pt-BR-u-ca-gregory`. [LocaleTag.parse] reads all of them as `pt_BR`,
/// keeps a script (`zh_Hant`, `sr_Latn`) and drops variants and
/// extensions, so a tag never falls to English because of its spelling.
///
/// format reads the language of its helpers with it, and money the country
/// of `Currency.current` and `Currency.languageOf`, so both read a tag
/// alike: `pt_BR.UTF-8` writes Brazilian Portuguese and pays in reais.
///
/// [resolve] then finds the closest locale a data set knows: the full tag,
/// the language with its script, the language with its region, the
/// Chinese of the script, the language, and English last.
///
/// ```dart
/// final tag = LocaleTag.parse('zh-Hant-HK');
/// tag.name;                          // zh_Hant_HK
/// tag.country;                       // HK
/// tag.resolve({'zh', 'zh_HK'}.contains); // zh_HK
/// ```
@immutable
final class LocaleTag {
  /// The tag of a text that holds no language, which formats in English.
  static final LocaleTag undetermined = LocaleTag._(
    language: 'und',
    script: null,
    region: null,
  );

  /// What follows a tag in a POSIX locale: `.UTF-8`, `@euro`.
  static final RegExp _encoding = RegExp('[.@]');

  /// The separators of the parts of a tag.
  static final RegExp _separator = RegExp('[-_]');

  /// A language subtag of BCP 47: two to eight letters.
  static final RegExp _languagePattern = RegExp(r'^[a-z]{2,8}$');

  /// A script subtag of BCP 47: four letters, such as `Hant`.
  static final RegExp _scriptPattern = RegExp(r'^[A-Za-z]{4}$');

  /// A region subtag of BCP 47: two letters, or three digits for an area.
  static final RegExp _regionPattern = RegExp(r'^([A-Za-z]{2}|[0-9]{3})$');

  /// An ISO 3166 country code, as opposed to a UN M49 area such as `419`.
  static final RegExp _countryPattern = RegExp(r'^[A-Z]{2}$');

  /// The language in lower case: `pt`, `und` when the text held none.
  final String language;

  /// The script in title case, such as `Hant` or `Latn`, `null` when the
  /// tag names none.
  final String? script;

  /// The region in upper case, such as `BR` or `419`, `null` when the tag
  /// names none.
  final String? region;

  /// The tag with its parts joined by underscores, as intl names a locale:
  /// `pt_BR`, `zh_Hant_TW`.
  final String name;

  LocaleTag._({
    required this.language,
    required this.script,
    required this.region,
  }) : name = [language, ?script, ?region].join('_');

  /// The tag [text], `und` for a text that holds no language.
  factory LocaleTag.parse(String text) {
    final cut = text.trim().split(_encoding).first;
    final parts = cut.split(_separator);
    final language = parts.first.toLowerCase();
    if (!_languagePattern.hasMatch(language)) return undetermined;
    String? script;
    String? region;
    for (final part in parts.skip(1)) {
      if (script == null && region == null && _scriptPattern.hasMatch(part)) {
        script = '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}';
      } else if (region == null && _regionPattern.hasMatch(part)) {
        region = part.toUpperCase();
      } else {
        break;
      }
    }
    return LocaleTag._(language: language, script: script, region: region);
  }

  /// [region] when it is a country, `null` for an area such as `419` or
  /// when the tag names no region.
  String? get country {
    final region = this.region;
    return region != null && _countryPattern.hasMatch(region) ? region : null;
  }

  /// Whether the tag names an area such as `419`, Latin America, which
  /// has no single country.
  bool get hasArea => region != null && country == null;

  /// The locales tried for this tag, closest first, English last.
  List<String> get candidates {
    final script = this.script;
    final region = this.region;
    return [
      if (script != null && region != null) '${language}_${script}_$region',
      if (script != null) '${language}_$script',
      if (region != null) '${language}_$region',
      if (language == 'zh' && script == 'Hant') 'zh_TW',
      if (language == 'zh' && script == 'Hans') 'zh_CN',
      language,
      'en',
    ];
  }

  /// The first of [candidates] that [exists] accepts, else `en`.
  String resolve(bool Function(String locale) exists) {
    for (final candidate in candidates) {
      if (exists(candidate)) return candidate;
    }
    return 'en';
  }
}
