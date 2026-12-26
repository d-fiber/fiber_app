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

import 'package:fiber_app/src/values/format/format_in.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:fiber_app/src/values/format/language/language_source.dart';
import 'package:fiber_app/src/values/format/numbers/currency_helper.dart';
import 'package:fiber_app/src/values/format/numbers/number_helper.dart';
import 'package:fiber_app/src/values/format/time/date_helper.dart';
import 'package:fiber_app/src/values/format/time/duration_helper.dart';
import 'package:fiber_app/src/values/format/time/relative_time_helper.dart';
import 'package:fiber_app/src/values/format/units/unit_helper.dart';
import 'package:fiber_app/src/values/kit_common/language/tagged_language.dart';
import 'package:intl/intl.dart';

/// Every formatter of the app in one place, each one writing in the
/// language of the app.
///
/// Use it whenever a screen shows a date, a price, a duration or a measure,
/// instead of building a formatter or a string by hand: the text follows the
/// language of the user, with its plural forms, its separators and its units,
/// and it changes everywhere at the next build when the user picks another
/// language.
///
/// The `S.delegate` that strings generates ties it to the language of the
/// app when the app loads, so there is nothing to set up: call a helper.
/// An app without strings sets [language] once in `main`.
///
/// ```dart
/// Format.date.long(order.date);                      // vendredi 27 novembre 2026
/// Format.relative.from(time: message.sentAt);        // il y a 5 minutes
/// Format.number.percent(ratio: 0.25);                // 25 %
/// Format.currency.format(money: cart.total);         // 12,50 €
/// Format.duration.long(duration: trip.duration);     // 1 heure et 5 minutes
/// Format.unit.distance(length: trip.length);         // 12,5 km
/// ```
///
/// A text that must stay in one language, whatever the app shows, reads
/// the same helpers from [languageOf], which takes the `Language` that
/// strings generates:
///
/// ```dart
/// Format.languageOf(Language.fr).date.long(order.date); // vendredi 27 novembre 2026
/// ```
final class Format {
  static final FormatLanguage _language = FormatLanguage(Intl.getCurrentLocale);
  static final Map<String, FormatIn> _languages = {};

  /// Dates and times: `Format.date.short(date)`.
  static final DateHelper date = DateHelper(_language);

  /// How far a moment is from now: `Format.relative.from(time: time)`.
  static final RelativeTimeHelper relative = RelativeTimeHelper(_language);

  /// Numbers, percentages and compact numbers: `Format.number.decimal(value: n)`.
  static final NumberHelper number = NumberHelper(_language);

  /// Prices, in euros until its `currency` is set:
  /// `Format.currency.price(amount: p)`.
  static final CurrencyHelper currency = CurrencyHelper(language: _language);

  /// Durations: `Format.duration.clock(d)`.
  static final DurationHelper duration = DurationHelper(_language);

  /// The measures of `measure` and any `MeasureUnit`:
  /// `Format.unit.distance(length: Length.meters(1250))`.
  static final UnitHelper unit = UnitHelper(_language);

  const Format._();

  /// Where the helpers read the language of the app: it is asked
  /// again at each call, so a change of language needs nothing more.
  ///
  /// The `S.delegate` that strings generates already sets it to
  /// `() => S.current.tag` each time the app resolves its language, so an
  /// app with strings never does. An app without strings sets it once in
  /// `main`; with fiber_app, after `runApp`, which points the helpers to the
  /// language of the device first. It is not the way to write one text in
  /// another language: that is [languageOf].
  ///
  /// ```dart
  /// Format.language = () => settings.language;
  /// Format.date.long(order.date); // vendredi 27 novembre 2026
  /// ```
  static LanguageSource get language => _language.source;

  /// Ties the helpers to the language that [source] gives at each call.
  static set language(LanguageSource source) => _language.source = source;

  /// The helpers in [language], whatever the language of the app is: for a
  /// text that must not follow the app, such as an email to a customer in
  /// their own language.
  ///
  /// [language] is a value of the `Language` enum that strings generates,
  /// so only the languages of `strings.csv` fit. Prices use the currency of
  /// [currency] when a call names none. Each language is built once, so
  /// calling it in a `build` costs nothing.
  ///
  /// ```dart
  /// Format.date.long(date);                                    // follows the app
  /// Format.languageOf(Language.fr).date.long(date);            // vendredi 27 novembre 2026
  /// Format.languageOf(Language.fr).currency.format(money: total); // 12,50 €
  /// Format.languageOf(Language.en).unit.distance(length: Length.meters(1250)); // 0.8 mi
  /// ```
  static FormatIn languageOf(TaggedLanguage language) =>
      _languages[language.tag] ??= FormatIn(language: FormatLanguage.fixed(language.tag), appCurrency: currency);
}
