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

import 'package:fiber_app/src/values/format/errors/format_error.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:fiber_app/src/values/format/numbers/decimal_digits.dart';
import 'package:fiber_app/src/values/format/numbers/localized_digits.dart';
import 'package:fiber_app/src/values/format/numbers/number_format_writing.dart';
import 'package:fiber_app/src/values/format/numbers/number_limits.dart';
import 'package:fiber_app/src/values/money/currency/currency.g.dart';
import 'package:fiber_app/src/values/money/money/money.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

/// Prices written as the language of the app writes them, in [currency]
/// unless a call names another one.
///
/// Use [format] for a [Money] the app computed: it is written exactly, in
/// its own currency. Use [price] for a plain number you only display, such
/// as a price an API sends as a `double`. Each price shows the decimals of
/// its currency (none for the yen, three for the Bahraini dinar) unless a
/// call asks otherwise.
///
/// ```dart
/// Format.currency.format(money: Money.parse(text: '12.50', currency: .eur)); // 12,50 € in French
/// Format.currency.price(amount: 12.5);                 // 12,50 € in French
/// Format.currency.price(amount: 12.5, currency: .usd); // 12,50 USD in French
/// Format.currency.compact(amount: 1250000);            // 1,25 M €
/// Format.currency.currency = Format.currency.regional; // CHF for fr_CH
/// ```
final class CurrencyHelper {
  /// The language the prices are written in.
  @internal
  final FormatLanguage language;

  /// The currency of the prices that name none, the euro until it is set.
  Currency currency;

  /// The English symbol of each currency, such as `€`, `$` or `KWD`; one
  /// table for every language keeps a price the same symbol everywhere.
  static final Map<Currency, String> _englishSymbols = {
    for (final currency in Currency.values)
      currency: NumberFormat.simpleCurrency(
        locale: 'en',
        name: currency.code,
      ).currencySymbol,
  };

  /// The symbols that more than one currency uses.
  static final Set<String> _sharedSymbols = () {
    final seen = <String>{};
    final shared = <String>{};
    for (final entry in _englishSymbols.entries) {
      final symbol = entry.value;
      if (symbol != entry.key.code && !seen.add(symbol)) {
        shared.add(symbol);
      }
    }
    return shared;
  }();

  /// The currency formats already built, by language, currency, symbol and
  /// count of decimals.
  static final Map<String, NumberFormat> _currencyFormats = {};

  /// The compact currency formats already built, by language, currency and
  /// symbol.
  static final Map<String, NumberFormat> _compactFormats = {};

  /// Prices in [language], in [currency] by default. An app reads it from
  /// `Format.currency` or `Format.languageOf(Language.fr).currency` and
  /// never builds one.
  @internal
  CurrencyHelper({required this.language, this.currency = Currency.eur});

  /// The currency of the region of the language, such as the Swiss franc
  /// for `fr_CH` or the euro for `fr`, or [currency] when the language has
  /// no region with a currency of its own.
  Currency get regional => Currency.ofRegion(language.region ?? '') ?? currency;

  /// [amount] in [currency], or in the default one, with the decimals of
  /// that currency unless [digits] says otherwise.
  ///
  /// A `double` such as `0.1 + 0.2` is written as it is stored, and a half
  /// is rounded away from zero (`price(amount: 1234.5, currency: .jpy)` is
  /// `¥1,235`); an amount the app computed belongs in a [Money], written
  /// by [format]. A negative amount that rounds to zero is written without
  /// its sign. Throws an [InvalidDigitsError] unless [digits] is between 0
  /// and 15.
  String price({required num amount, Currency? currency, int? digits}) {
    final chosen = currency ?? this.currency;
    final shown = digits ?? chosen.digits;
    checkDigits(shown);
    return _formatter(
      currency: chosen,
      digits: shown,
    ).writeNumber(value: amount, digits: shown);
  }

  /// [money] in its own currency, with the decimals of that currency unless
  /// [digits] says otherwise.
  ///
  /// The text is exact for any amount a [Money] holds, so 0.10 € plus
  /// 0.20 € is written `0,30 €`. Fewer [digits] than the currency has round
  /// half to even; more [digits] add zeros. Throws an [InvalidDigitsError]
  /// unless [digits] is between 0 and 15.
  ///
  /// ```dart
  /// Format.currency.format(money: Money.parse(text: '1234.5', currency: .eur));     // 1 234,50 €
  /// Format.currency.format(money: Money.parse(text: '1.5', currency: .kwd));        // 1,500 KWD
  /// Format.currency.format(money: Money.of(amount: 12.5, currency: .eur), digits: 0); // 12 €
  /// ```
  String format({required Money money, int? digits}) {
    final currency = money.currency;
    final shown = digits ?? currency.digits;
    checkDigits(shown);
    final formatter = _formatter(currency: currency, digits: shown);
    final dropped = currency.digits - shown;
    final units = dropped > 0
        ? money.divide(divisor: tenToThe(dropped)).minorUnits
        : money.minorUnits;
    final unitDigits = dropped > 0 ? shown : currency.digits;
    final scale = tenToThe(unitDigits);
    final whole = units ~/ scale;
    final fraction =
        units.remainder(scale).abs() * tenToThe(shown - unitDigits);
    final text = formatter.format(whole);
    final isWrittenNegative = whole < 0;
    final prefix = isWrittenNegative
        ? formatter.negativePrefix
        : formatter.positivePrefix;
    final suffix = isWrittenNegative
        ? formatter.negativeSuffix
        : formatter.positiveSuffix;
    var core = text.substring(prefix.length, text.length - suffix.length);
    if (shown > 0) {
      core =
          core.substring(0, core.length - shown) +
          formatter.symbols.localize(fraction.toString().padLeft(shown, '0'));
    }
    return formatter.affixed(core: core, isNegative: units < 0);
  }

  /// [money] shortened for a small space, in its own currency, with the
  /// same symbol as [format]: `1,25 M €`.
  String formatCompact(Money money) =>
      compact(amount: money.amount, currency: money.currency);

  /// [amount] shortened for a small space, with the same symbol as
  /// [price]: `1,25 M €`.
  ///
  /// `NaN`, infinity and an amount of 2^63 or more are written as [price]
  /// writes them.
  String compact({required num amount, Currency? currency}) {
    final chosen = currency ?? this.currency;
    if (!amount.isFinite || amount.isBeyondInt) {
      return price(amount: amount, currency: chosen);
    }
    final locale = language.numberLocale;
    final shown = symbol(chosen);
    return (_compactFormats['$locale ${chosen.code} $shown'] ??=
            NumberFormat.compactCurrency(
              locale: locale,
              name: chosen.code,
              symbol: shown,
            ))
        .format(amount);
  }

  /// The symbol of [currency], or of the default one: `€`, `¥`.
  ///
  /// A symbol that several currencies share, such as `$`, `kr` or `din`,
  /// would not tell them apart, so such a currency is written with its ISO
  /// 4217 code (`KWD`, `BHD`, `CAD`), except for the currency of the region
  /// of the language, which keeps the symbol its users know: `$` for the
  /// dollar in American English, `kr` for the krona in Swedish.

  String symbol([Currency? currency]) {
    final chosen = currency ?? this.currency;
    final shared = _englishSymbols[chosen] ?? chosen.code;
    if (!_sharedSymbols.contains(shared) || chosen == regional) return shared;
    return chosen.code;
  }

  /// The currency format of [currency] with [digits] decimals in the
  /// language now, built once and reused.
  NumberFormat _formatter({required Currency currency, required int digits}) {
    final locale = language.numberLocale;
    final shown = symbol(currency);
    return _currencyFormats['$locale ${currency.code} $shown $digits'] ??=
        NumberFormat.currency(
          locale: locale,
          name: currency.code,
          symbol: shown,
          decimalDigits: digits,
        );
  }
}
