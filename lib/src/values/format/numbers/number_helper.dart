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
import 'package:fiber_app/src/values/format/numbers/number_format_writing.dart';
import 'package:fiber_app/src/values/format/numbers/number_limits.dart';
import 'package:fiber_app/src/values/format/numbers/number_reader.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

/// Numbers written as the language of the app writes them: its digits, its
/// decimal separator, its grouping of thousands.
///
/// Use it, through `Format.number`, for any count, ratio or score a screen
/// shows, and [parse] to read back a number the user typed. For money use
/// `Format.currency`, for a measure `Format.unit`.
///
/// ```dart
/// Format.number.decimal(value: 1234.5);   // 1 234,5 in French, 1,234.5 in English
/// Format.number.percent(ratio: 0.25);     // 25 %
/// Format.number.compact(1200);     // 1,2 k
/// Format.number.parse('1 234,5');  // 1234.5 in French
/// ```
///
/// A `double` is written as it is stored, so `1.005` with two decimals is
/// `1.00`: a computed amount of money belongs in a `Money`. A negative
/// number that rounds to zero is written `0`, never `-0`, and a number of
/// 2^63 or more is written in scientific notation, such as `1.5E25`.
final class NumberHelper {
  /// The language the numbers are written in.
  @internal
  final FormatLanguage language;

  /// The decimals [decimal] writes when it is given no count, at most.
  static const int _defaultDigits = 3;

  /// The percentage formats, by language and count of decimals.
  static final Map<String, NumberFormat> _percentFormats = {};

  /// The compact formats, by language.
  static final Map<String, NumberFormat> _compactFormats = {};

  /// The readers of [parse], by language.
  static final Map<String, NumberReader> _readers = {};

  /// Numbers in [language]. An app reads it from `Format.number` or
  /// `Format.languageOf(Language.fr).number` and never builds one.
  @internal
  const NumberHelper(this.language);

  /// [value] with its thousands grouped, and [digits] decimals when it is
  /// given, else as many as it has, up to three.
  ///
  /// Throws an [InvalidDigitsError] unless [digits] is between 0 and 15.
  String decimal({required num value, int? digits}) {
    if (digits == null) {
      return language.decimalFormat.writeNumber(
        value: value,
        digits: _defaultDigits,
      );
    }
    checkDigits(digits);
    return language
        .decimalFormatWith(digits)
        .writeNumber(value: value, digits: digits);
  }

  /// [value] rounded to a whole number, a half away from zero, its
  /// thousands grouped.
  String integer(num value) {
    if (!value.isFinite || value.isBeyondInt) {
      return decimal(value: value, digits: 0);
    }
    return decimal(value: value.round(), digits: 0);
  }

  /// [ratio] as a percentage, `0.25` being `25 %`, with [digits] decimals.
  ///
  /// Throws an [InvalidDigitsError] unless [digits] is between 0 and 15.
  String percent({required num ratio, int digits = 0}) {
    checkDigits(digits);
    final locale = language.numberLocale;
    final format = _percentFormats['$locale $digits'] ??=
        NumberFormat.decimalPercentPattern(
          locale: locale,
          decimalDigits: digits,
        );
    final hundredths = ratio * 100;
    if (hundredths.isBeyondInt) {
      return format.affixed(
        core: format.scientific(hundredths),
        isNegative: ratio.isNegative,
      );
    }
    final isZero = hundredths.withUnsignedZero(digits) == 0;
    return format.format(isZero ? 0 : ratio);
  }

  /// [value] shortened for a small space: `1,2 k`, `3,4 M`.
  ///
  /// A number under 1, `NaN` or infinity has nothing to shorten and is
  /// written as [decimal] writes it.
  String compact(num value) {
    if (!value.isFinite || value.abs() < 1 || value.isBeyondInt) {
      return decimal(value: value);
    }
    final locale = language.numberLocale;
    return (_compactFormats[locale] ??= NumberFormat.compact(
      locale: locale,
    )).format(value);
  }

  /// The number [text] holds, written in the language of the app, `null`
  /// when it holds none.
  ///
  /// `1 234,5` reads as `1234.5` in French. The digits of the language and
  /// the ASCII ones are both read, so `۱۲٫۵` and `12٫5` are 12.5 in Persian.
  /// A separator the language would not put there is refused rather than
  /// guessed: `1 234,5` and `1,2,3` are `null` in English, not 12345 and
  /// 123. Exponents, percentages, `NaN` and infinity are refused too.
  double? parse(String text) {
    final locale = language.numberLocale;
    return (_readers[locale] ??= NumberReader(
      language.decimalFormat,
    )).read(text);
  }
}
