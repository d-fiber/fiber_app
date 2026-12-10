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

import 'dart:math' as math;

import 'package:fiber_app/src/values/format/numbers/localized_digits.dart';
import 'package:fiber_app/src/values/format/numbers/number_limits.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

/// The way every helper writes a number, so that a negative number that
/// rounds to zero is written `0` and a number of 2^63 or more is written in
/// [scientific] notation instead of a wrong value.
@internal
extension NumberFormatWritingExtension on NumberFormat {
  /// [value] written by this format, in scientific notation when it is
  /// 2^63 or more, and without the sign of a zero once rounded to [digits]
  /// decimals.
  String writeNumber({required num value, required int digits}) {
    if (value.isBeyondInt) {
      return affixed(core: scientific(value), isNegative: value.isNegative);
    }
    return format(value.withUnsignedZero(digits));
  }

  /// [core], a number written without its sign, between the prefix and the
  /// suffix this format puts around a negative number when [isNegative] is
  /// true and around a positive one otherwise, such as `-` or `€`.
  String affixed({required String core, required bool isNegative}) =>
      isNegative ? '$negativePrefix$core$negativeSuffix' : '$positivePrefix$core$positiveSuffix';

  /// [whole] written by this format without its sign, prefix and suffix,
  /// its [digits] decimals replaced by [fraction], so that an exact amount
  /// keeps every decimal a `double` would lose: `1 234,50` for 1234 and 50
  /// in French.
  String withFraction({required int whole, required int fraction, required int digits}) {
    final text = format(whole);
    final isNegative = whole < 0;
    final prefix = isNegative ? negativePrefix : positivePrefix;
    final suffix = isNegative ? negativeSuffix : positiveSuffix;
    final core = text.substring(prefix.length, text.length - suffix.length);
    if (digits == 0) return core;
    return core.substring(0, core.length - digits) + symbols.localize(fraction.toString().padLeft(digits, '0'));
  }

  /// The magnitude of [value] in scientific notation with the digits, the
  /// decimal separator and the exponent symbol of this format, such as
  /// `1,5E25` in French; the sign is left to the caller.
  String scientific(num value) {
    final digits = BigInt.from(value.abs()).toString();
    var exponent = digits.length - 1;
    final kept = digits.substring(1, math.min(digits.length, 6));
    final scale = math.pow(10, _mantissaDigits);
    var mantissa = (double.parse('${digits[0]}.$kept') * scale).round() / scale;
    if (mantissa >= 10) {
      mantissa /= 10;
      exponent++;
    }
    final text = mantissa.toStringAsFixed(_mantissaDigits).replaceFirst(_trailingZeros, '');
    return '${symbols.localize(text)}${symbols.EXP_SYMBOL}'
        '${symbols.localize('$exponent')}';
  }
}

/// The decimals kept on the mantissa of a number in scientific notation.
const int _mantissaDigits = 3;

/// The zeros a mantissa does not need, and its dot when no decimal is left:
/// `1.500` is `1.5`, `2.000` is `2`.
final RegExp _trailingZeros = RegExp(r'\.?0+$');
