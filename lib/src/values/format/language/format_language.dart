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

import 'package:fiber_app/src/values/format/cldr/cldr_locale_data.dart';
import 'package:fiber_app/src/values/kit_common/language/locale_tag.dart';
import 'package:intl/date_symbol_data_custom.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/date_time_patterns.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

/// A function that returns the language tag of the app, such as
/// `() => S.current.tag`, asked at each call so the helpers follow a change
/// of language.
typedef LanguageSource = String Function();

/// The language a helper writes in: the one of the app for the helpers of
/// `Format`, a fixed one for those of `Format.languageOf`.
///
/// It stays inside the package, so an app picks a language only through
/// `Format.languageOf(Language.fr)`, never with a free text.
///
/// The tag may come in any spelling a device or a settings screen uses:
/// `pt-BR`, `pt_BR`, `PT_br`, ` pt-BR `, `pt_BR.UTF-8` and
/// `pt-BR-u-ca-gregory` all write Brazilian Portuguese, and `zh-Hant`
/// Traditional Chinese. A tag that names no language, such as an empty
/// one, or a language with no data, writes English.
///
/// ```dart
/// final language = FormatLanguage.fixed('pt-BR');
/// language.tag;    // pt_BR
/// language.short;  // pt
/// language.region; // BR
/// ```
final class FormatLanguage {
  /// The tag read from each text, so a text is parsed once.
  static final Map<String, LocaleTag> _tags = {};

  /// The number locale of each tag.
  static final Map<String, String> _numberLocales = {};

  /// The date locale of each tag.
  static final Map<String, String> _dateLocales = {};

  /// The decimal format of each number locale, built once since building
  /// one is slow.
  static final Map<String, NumberFormat> _decimalFormats = {};

  /// The decimal formats with a fixed count of decimals, by language and
  /// count.
  static final Map<String, NumberFormat> _digitFormats = {};

  /// Whether the names of the days and months of every language are loaded.
  static bool _isDateDataLoaded = false;

  /// The function asked at each call for the language, such as
  /// `() => S.current.tag`; every helper sharing this language follows a
  /// new one from the next call.
  LanguageSource source;

  /// The language that [source] gives at each call.
  FormatLanguage(this.source);

  /// Always [tag], such as `fr` or `pt-BR`.
  FormatLanguage.fixed(String tag) : source = (() => tag);

  /// The language now, read from [source].
  LocaleTag get _locale {
    final text = source();
    return _tags[text] ??= LocaleTag.parse(text);
  }

  /// The language now, with its parts joined by underscores: `fr`, `pt_BR`,
  /// `zh_Hant_TW`; `und` when [source] gives no language.
  String get tag => _locale.name;

  /// The language without its script and region: `pt` for `pt_BR`.
  String get short => _locale.language;

  /// The country of [tag], or the most likely one for its language: `BR`
  /// for `pt_BR`, `FR` for `fr`, `US` for `en`; `null` when the tag names an
  /// area, as `es_419` names Latin America.
  String? get region {
    final locale = _locale;
    if (locale.hasArea) return null;
    return locale.country ?? cldr.region;
  }

  /// [tag], or the closest language numbers can be written in, else `en`.
  String get numberLocale {
    final locale = _locale;
    return _numberLocales[locale.name] ??= locale.resolve(
      NumberFormat.localeExists,
    );
  }

  /// The phrases of [tag]: relative times, unit words and unit lists.
  @internal
  CldrLocaleData get cldr => CldrLocaleData.of(tag);

  /// The decimal format of [numberLocale], its thousands grouped and up to
  /// three decimals, shared by every helper and never changed.
  @internal
  NumberFormat get decimalFormat {
    final locale = numberLocale;
    return _decimalFormats[locale] ??= NumberFormat.decimalPattern(locale);
  }

  /// The decimal format of [numberLocale] that always writes [digits]
  /// decimals, shared by every helper and never changed.
  @internal
  NumberFormat decimalFormatWith(int digits) {
    final locale = numberLocale;
    return _digitFormats['$locale $digits'] ??=
        NumberFormat.decimalPatternDigits(
          locale: locale,
          decimalDigits: digits,
        );
  }

  /// [tag], or the closest language dates can be written in, else `en`.
  ///
  /// The first call loads the names of the days and months of every
  /// language, so a date needs no setup before it.
  String get dateLocale {
    _loadDateData();
    final locale = _locale;
    return _dateLocales[locale.name] ??= locale.resolve(
      DateFormat.localeExists,
    );
  }

  /// Loads the date data of intl for every language, once.
  ///
  /// Each language is added one by one rather than through
  /// `initializeDateFormatting`, which does nothing once the
  /// `GlobalMaterialLocalizations` of Flutter loaded the languages of
  /// Material first: the languages Material lacks would then fail.
  static void _loadDateData() {
    if (_isDateDataLoaded) return;
    final symbols = dateTimeSymbolMap();
    final patterns = dateTimePatternMap();
    for (final locale in symbols.keys) {
      initializeDateFormattingCustom(
        locale: locale,
        symbols: symbols[locale],
        patterns: patterns[locale],
      );
    }
    _isDateDataLoaded = true;
  }
}
