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

import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:fiber_app/src/values/format/numbers/currency_helper.dart';
import 'package:fiber_app/src/values/format/numbers/number_helper.dart';
import 'package:fiber_app/src/values/format/time/date_helper.dart';
import 'package:fiber_app/src/values/format/time/duration_helper.dart';
import 'package:fiber_app/src/values/format/time/relative_time_helper.dart';
import 'package:fiber_app/src/values/format/units/unit_helper.dart';
import 'package:meta/meta.dart';

/// The helpers of `Format`, writing in one language whatever the language
/// of the app is. Get it from `Format.languageOf`.
///
/// Use it for a text that must not follow the app, such as a receipt sent
/// to a customer in their own language, or a label shown in two languages
/// side by side:
///
/// ```dart
/// final french = Format.languageOf(Language.fr);
/// french.date.long(order.date);                    // vendredi 27 novembre 2026
/// french.currency.format(money: order.total);      // 12,50 €
/// Format.languageOf(Language.en).unit.distance(length: trip.length); // 7.8 mi
/// ```
final class FormatIn {
  /// Dates and times: `date.long(date)`.
  final DateHelper date;

  /// How far a moment is from now: `relative.from(time: time)`.
  final RelativeTimeHelper relative;

  /// Numbers, percentages and compact numbers: `number.percent(ratio: r)`.
  final NumberHelper number;

  /// Durations: `duration.long(duration: d)`.
  final DurationHelper duration;

  /// The measures of `measure`: `unit.distance(length: l)`.
  final UnitHelper unit;

  final CurrencyHelper _currency;
  final CurrencyHelper _appCurrency;

  /// The helpers in [language], their prices in the currency of
  /// [appCurrency] when a call names none.
  @internal
  FormatIn({
    required FormatLanguage language,
    required CurrencyHelper appCurrency,
  }) : date = DateHelper(language),
       relative = RelativeTimeHelper(language),
       number = NumberHelper(language),
       duration = DurationHelper(language),
       unit = UnitHelper(language),
       _currency = CurrencyHelper(
         language: language,
         currency: appCurrency.currency,
       ),
       _appCurrency = appCurrency;

  /// Prices, in the currency `Format.currency` uses when a call names none:
  /// `currency.format(money: total)`.
  CurrencyHelper get currency => _currency..currency = _appCurrency.currency;
}
