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

import 'package:fiber_app/src/values/kit_common/arithmetic/allocation.dart';
import 'package:fiber_app/src/values/kit_common/arithmetic/exact_decimal.dart';
import 'package:fiber_app/src/values/kit_common/arithmetic/rounding_mode.dart';
import 'package:fiber_app/src/values/money/currency/currency.g.dart';
import 'package:fiber_app/src/values/money/errors/money_error.dart';
import 'package:fiber_app/src/values/money/money/money_text.dart';
import 'package:meta/meta.dart';

/// An amount of money in one [Currency], counted in whole minor units: cents
/// for the euro, thousandths for the Kuwaiti dinar, whole yens for the yen.
///
/// Use it for every price, total, discount or share. A `double` cannot hold
/// 0.1 exactly, so `0.1 + 0.2` gives `0.30000000000000004` and a cart of
/// many lines ends a cent off. With [Money] a sum is exact, and a product
/// or a share is rounded once, by a [RoundingMode] you see in the call.
///
/// Amounts in two currencies never mix: adding, subtracting or comparing
/// them throws a [CurrencyMismatchError], since only the caller knows the
/// exchange rate. Every operation returns a new [Money].
///
/// ```dart
/// final price = Money.parse(text: '19.99', currency: .eur);
/// final cart = Money.sum(amounts: [price, price * 2], currency: .eur); // EUR 59.97
/// final discount = cart.percent(percent: 10);                // EUR 6.00
/// final shares = Money.of(amount: 10, currency: .eur).split(3);       // 3.34, 3.33, 3.33
/// Money.of(amount: 0.1, currency: .eur) + Money.of(amount: 0.2, currency: .eur) == Money.of(amount: 0.3, currency: .eur); // true
/// ```
///
/// Writing an amount for a screen belongs to `format`, through
/// `Format.currency.format(money)`; [toString] is for debugging only.
@immutable
final class Money implements Comparable<Money> {
  /// How many minor units of [currency] the amount counts, negative for a
  /// debt or a refund: 1999 for 19.99 EUR.
  final int minorUnits;

  /// The currency of the amount, which sets how many minor units make one
  /// major unit.
  final Currency currency;

  /// The largest count of minor units, 2^52, whose sum with another as
  /// large stays exact in an `int`, on the VM and on the web.
  static const int _exactLimit = 4503599627370496;

  /// A hundred, what a percentage is divided by.
  static final BigInt _hundred = BigInt.from(100);

  /// Ten to the power of each count of decimals a [Currency] may have.
  static final List<BigInt> _scales = [
    for (var digits = 0; digits <= _maxDigits; digits++)
      BigInt.from(10).pow(digits),
  ];

  /// The most decimals any [Currency] has, 3 for the Kuwaiti dinar.
  static final int _maxDigits = Currency.values.fold(
    0,
    (most, currency) => math.max(most, currency.digits),
  );

  /// [minorUnits] minor units of [currency]: `Money.minor(minorUnits: 1999, currency: .eur)` is
  /// 19.99 EUR and `Money.minor(minorUnits: 1999, currency: .jpy)` is 1999 JPY.
  const Money.minor({required this.minorUnits, required this.currency});

  /// Nothing, in [currency].
  const Money.zero(this.currency) : minorUnits = 0;

  /// [amount] in major units of [currency], such as `19.99` euros, brought
  /// to whole minor units by [rounding].
  ///
  /// A `double` is read as the shortest decimal that gives it back, so
  /// `Money.of(amount: 0.1, currency: .eur)` is exactly 10 cents and `Money.of(amount: 0.125, currency: .eur)`
  /// is 12 cents, a half rounded to even. Throws an [InvalidAmountError]
  /// for a value that is not finite and a [MoneyOverflowError] for one too
  /// large to count.
  factory Money.of({
    required num amount,
    required Currency currency,
    RoundingMode rounding = .halfEven,
  }) {
    return Money._ofDecimal(
      decimal: _decimalOf(amount),
      currency: currency,
      rounding: rounding,
    );
  }

  /// The amount written [text] in major units of [currency], brought to
  /// whole minor units by [rounding].
  ///
  /// [text] is a plain decimal with a dot: `19.99`, `-0.5`, `.5`, `+3` or
  /// `1.5e3`. Grouping, spaces, symbols and commas are refused, since
  /// reading what a user typed in their language belongs to `format`.
  /// Throws an [InvalidAmountError] for any other text.
  ///
  /// ```dart
  /// Money.parse(text: '19.99', currency: .eur);  // EUR 19.99
  /// Money.parse(text: '1.0005', currency: .kwd); // KWD 1.000, a half rounded to even
  /// Money.parse(text: '12,50', currency: .eur);  // throws InvalidAmountError
  /// ```
  factory Money.parse({
    required String text,
    required Currency currency,
    RoundingMode rounding = .halfEven,
  }) {
    final money = tryParse(text: text, currency: currency, rounding: rounding);
    if (money == null) {
      throw InvalidAmountError(text);
    }
    return money;
  }

  /// The sum of [amounts], all in [currency], which is also the currency of
  /// the zero an empty [amounts] gives.
  ///
  /// Throws a [CurrencyMismatchError] for an amount in another currency.
  ///
  /// ```dart
  /// Money.sum(amounts: [Money.of(amount: 4.2, currency: .eur), Money.of(amount: 7.4, currency: .eur)], currency: .eur); // EUR 11.60
  /// Money.sum(amounts: [], currency: .jpy);                                         // JPY 0
  /// ```
  factory Money.sum({
    required Iterable<Money> amounts,
    required Currency currency,
  }) {
    var total = 0;
    BigInt? bigTotal;
    for (final amount in amounts) {
      if (amount.currency != currency) {
        throw CurrencyMismatchError(left: currency, right: amount.currency);
      }
      final units = amount.minorUnits;
      if (bigTotal == null && _isExact(total) && _isExact(units)) {
        total += units;
      } else {
        bigTotal = (bigTotal ?? BigInt.from(total)) + BigInt.from(units);
      }
    }
    return bigTotal == null
        ? Money.minor(minorUnits: total, currency: currency)
        : Money._ofBig(units: bigTotal, currency: currency);
  }

  /// [decimal] major units of [currency], rounded by [rounding].
  factory Money._ofDecimal({
    required ExactDecimal decimal,
    required Currency currency,
    required RoundingMode rounding,
  }) => Money._ofBig(
    units: rounding.divide(
      numerator: decimal.unscaled * _scaleOf(currency),
      denominator: decimal.denominator,
    ),
    currency: currency,
  );

  /// [units] minor units of [currency], or a [MoneyOverflowError] when
  /// they do not fit in an `int`.
  factory Money._ofBig({required BigInt units, required Currency currency}) {
    if (!units.isValidInt) {
      throw MoneyOverflowError(minorUnits: units, currency: currency);
    }
    return Money.minor(minorUnits: units.toInt(), currency: currency);
  }

  /// The amount written [text], as [Money.parse] reads it, or `null` when
  /// [text] holds no decimal amount.
  static Money? tryParse({
    required String text,
    required Currency currency,
    RoundingMode rounding = .halfEven,
  }) {
    final decimal = ExactDecimal.tryParse(text);
    if (decimal == null) return null;
    return Money._ofDecimal(
      decimal: decimal,
      currency: currency,
      rounding: rounding,
    );
  }

  /// The amount in major units as a `double`, such as `19.99`, for a chart
  /// or a display that takes a number.
  ///
  /// A double cannot hold most decimals exactly, so this value is never
  /// computed with: arithmetic stays on [Money] and [minorUnits].
  double get amount => minorUnits / math.pow(10, currency.digits);

  /// Whether the amount is exactly zero.
  bool get isZero => minorUnits == 0;

  /// Whether the amount is below zero, such as a refund.
  bool get isNegative => minorUnits < 0;

  /// Whether the amount is above zero.
  bool get isPositive => minorUnits > 0;

  /// This amount plus [other], which must be in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  Money operator +(Money other) {
    _checkCurrency(other);
    if (_isExact(minorUnits) && _isExact(other.minorUnits)) {
      return Money.minor(
        minorUnits: minorUnits + other.minorUnits,
        currency: currency,
      );
    }
    return Money._ofBig(units: _big + other._big, currency: currency);
  }

  /// This amount less [other], which must be in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  Money operator -(Money other) {
    _checkCurrency(other);
    if (_isExact(minorUnits) && _isExact(other.minorUnits)) {
      return Money.minor(
        minorUnits: minorUnits - other.minorUnits,
        currency: currency,
      );
    }
    return Money._ofBig(units: _big - other._big, currency: currency);
  }

  /// The opposite amount: a price becomes a refund.
  ///
  /// Throws a [MoneyOverflowError] for the smallest `int`, whose opposite
  /// does not fit in one.
  Money operator -() => _isExact(minorUnits)
      ? Money.minor(minorUnits: -minorUnits, currency: currency)
      : Money._ofBig(units: -_big, currency: currency);

  /// This amount times [factor], a half rounded to even. Use [multiply] to
  /// choose the rounding.
  Money operator *(num factor) => multiply(factor: factor);

  /// This amount divided by [divisor], a half rounded to even. Use
  /// [divide] to choose the rounding, and [split] or [allocate] to share an
  /// amount without losing a minor unit.
  Money operator /(num divisor) => divide(divisor: divisor);

  /// Whether this amount is less than [other], in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  bool operator <(Money other) => compareTo(other) < 0;

  /// Whether this amount is at most [other], in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  bool operator <=(Money other) => compareTo(other) <= 0;

  /// Whether this amount is more than [other], in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  bool operator >(Money other) => compareTo(other) > 0;

  /// Whether this amount is at least [other], in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  bool operator >=(Money other) => compareTo(other) >= 0;

  /// This amount times [factor], computed exactly and brought to whole
  /// minor units by [rounding].
  ///
  /// [factor] is read as a decimal, like [Money.of] reads an amount, so
  /// `Money.of(amount: 10, currency: .eur).multiply(factor: 0.155)` is exactly 1.55 EUR. Throws an
  /// [InvalidAmountError] for a factor that is not finite.
  ///
  /// ```dart
  /// Money.of(amount: 1.25, currency: .eur).multiply(factor: 0.5);                    // EUR 0.62
  /// Money.of(amount: 1.25, currency: .eur).multiply(factor: 0.5, rounding: .halfUp); // EUR 0.63
  /// ```
  Money multiply({required num factor, RoundingMode rounding = .halfEven}) {
    final decimal = _decimalOf(factor);
    return _rounded(
      numerator: _big * decimal.unscaled,
      denominator: decimal.denominator,
      rounding: rounding,
    );
  }

  /// This amount divided by [divisor], computed exactly and brought to
  /// whole minor units by [rounding].
  ///
  /// The shares of a division do not always add back up to the amount
  /// (3 times a third of 1.00 EUR is 0.99 EUR); [split] and [allocate]
  /// keep the total. Throws a [MoneyDivisionByZeroError] when [divisor] is
  /// zero and an [InvalidAmountError] when it is not finite.
  Money divide({required num divisor, RoundingMode rounding = .halfEven}) {
    final decimal = _decimalOf(divisor);
    if (decimal.isZero) {
      throw MoneyDivisionByZeroError(
        minorUnits: minorUnits,
        currency: currency,
      );
    }
    return _rounded(
      numerator: _big * decimal.denominator,
      denominator: decimal.unscaled,
      rounding: rounding,
    );
  }

  /// [percent] percent of this amount, brought to whole minor units by
  /// [rounding]: `percent(10)` is a tenth.
  ///
  /// ```dart
  /// Money.of(amount: 37.4, currency: .eur).percent(percent: 10);  // EUR 3.74
  /// Money.of(amount: 19.99, currency: .eur).percent(percent: 20); // EUR 4.00
  /// ```
  Money percent({required num percent, RoundingMode rounding = .halfEven}) {
    final decimal = _decimalOf(percent);
    return _rounded(
      numerator: _big * decimal.unscaled,
      denominator: decimal.denominator * _hundred,
      rounding: rounding,
    );
  }

  /// The amount without its sign.
  Money abs() => isNegative ? -this : this;

  /// This amount shared in proportion to [ratios], every minor unit kept:
  /// the shares always add up to this amount.
  ///
  /// Use it to share a bill by weights, such as 70 % and 30 %. Every share
  /// is less than one minor unit away from its exact part, and a share whose
  /// ratio is zero gets nothing. Throws an [InvalidRatiosError] when
  /// [ratios] is empty, holds a negative ratio or adds up to zero.
  ///
  /// ```dart
  /// Money.of(amount: 10, currency: .eur).allocate([1, 1, 1]);    // 3.34, 3.33, 3.33
  /// Money.of(amount: 10, currency: .eur).allocate([2, 1, 1]);    // 5.00, 2.50, 2.50
  /// Money.of(amount: 1, currency: .eur).allocate([70, 30]);      // 0.70, 0.30
  /// Money.of(amount: 0.05, currency: .eur).allocate([1, 1, 98]); // 0.00, 0.00, 0.05
  /// ```
  List<Money> allocate(List<int> ratios) {
    final allocation =
        Allocation.tryOf(ratios) ?? (throw InvalidRatiosError(ratios));
    return [
      for (final share in allocation.share(_big))
        Money._ofBig(units: share, currency: currency),
    ];
  }

  /// This amount shared in [parts] equal shares, every minor unit kept: the
  /// first shares take the minor units an equal cut leaves over.
  ///
  /// Throws an [InvalidPartsError] when [parts] is less than 1.
  ///
  /// ```dart
  /// Money.of(amount: 10, currency: .eur).split(3); // 3.34, 3.33, 3.33
  /// Money.of(amount: -1, currency: .eur).split(3); // -0.34, -0.33, -0.33
  /// ```
  List<Money> split(int parts) {
    if (parts < 1) {
      throw InvalidPartsError(parts);
    }
    return allocate(List<int>.filled(parts, 1));
  }

  /// The smaller of this amount and [other], in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  Money min(Money other) => this <= other ? this : other;

  /// The larger of this amount and [other], in the same currency.
  ///
  /// Throws a [CurrencyMismatchError] otherwise.
  Money max(Money other) => this >= other ? this : other;

  /// A negative number when this amount is less than [other], zero when
  /// they are equal, a positive number otherwise.
  ///
  /// Throws a [CurrencyMismatchError] when [other] is in another currency,
  /// so a list of amounts in several currencies cannot be sorted by mistake.
  @override
  int compareTo(Money other) {
    _checkCurrency(other);
    return minorUnits.compareTo(other.minorUnits);
  }

  @override
  bool operator ==(Object other) =>
      other is Money &&
      other.minorUnits == minorUnits &&
      other.currency == currency;

  @override
  int get hashCode => Object.hash(minorUnits, currency);

  /// The code of the currency and the amount with a dot and every decimal of
  /// the currency, such as `EUR 12.50`, `JPY 1234` or `KWD -0.005`.
  ///
  /// It is the same in every language and meant for logs and tests only: a
  /// screen writes an amount with `Format.currency.format` of `format`.
  @override
  String toString() => moneyText(minorUnits: minorUnits, currency: currency);

  /// Whether [units] lies within [_exactLimit] of zero.
  static bool _isExact(int units) =>
      units >= -_exactLimit && units <= _exactLimit;

  /// The minor units of this amount, for the computations that may leave
  /// the range of an `int`.
  BigInt get _big => BigInt.from(minorUnits);

  /// Throws a [CurrencyMismatchError] unless [other] is in [currency].
  void _checkCurrency(Money other) {
    if (other.currency != currency) {
      throw CurrencyMismatchError(left: currency, right: other.currency);
    }
  }

  /// [numerator] over [denominator] minor units of [currency], brought to a
  /// whole count by [rounding].
  Money _rounded({
    required BigInt numerator,
    required BigInt denominator,
    required RoundingMode rounding,
  }) => Money._ofBig(
    units: rounding.divide(numerator: numerator, denominator: denominator),
    currency: currency,
  );

  /// [value] read as an exact decimal, or an [InvalidAmountError] when it
  /// is not finite.
  static ExactDecimal _decimalOf(num value) =>
      ExactDecimal.ofNum(value) ?? (throw InvalidAmountError('$value'));

  /// How many minor units of [currency] make one major unit: 100 for the
  /// euro, 1 for the yen.
  static BigInt _scaleOf(Currency currency) => _scales[currency.digits];
}
