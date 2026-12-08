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

import 'package:fiber_app/src/values/money/currency/currency.g.dart';
import 'package:fiber_app/src/values/money/money/money_text.dart';

/// A mistake in a computation on `Money`, thrown instead of a wrong amount.
///
/// Money that silently mixes euros with dollars, divides by zero, reads
/// `12,5O` as twelve euros or shares a bill in no part would put a wrong
/// figure on a bill. Each case
/// is a subclass, so a caller can match the one it expects:
///
/// ```dart
/// try {
///   Money.parse(text: input, currency: .eur);
/// } on InvalidAmountError catch (error) {
///   showError(error.text);
/// }
/// ```
sealed class MoneyError extends Error {
  MoneyError();

  /// What went wrong, in English, for a log or a debugger.
  String get message;

  @override
  String toString() => message;
}

/// Two amounts in different currencies were added, subtracted or compared.
///
/// Converting one into the other needs an exchange rate, which only the
/// caller knows, so the computation stops here.
final class CurrencyMismatchError extends MoneyError {
  /// The currency of the amount on the left of the operation.
  final Currency left;

  /// The currency of the amount on the right of the operation.
  final Currency right;

  /// An error for an amount in [right] combined with one in [left].
  CurrencyMismatchError({required this.left, required this.right});

  @override
  String get message =>
      'Cannot combine ${left.code} with ${right.code}: both amounts must be '
      'in the same currency.';
}

/// An amount was divided by zero.
final class MoneyDivisionByZeroError extends MoneyError {
  /// The count of minor units of the amount that was divided.
  final int minorUnits;

  /// The currency of the amount that was divided.
  final Currency currency;

  /// An error for a division by zero of [minorUnits] minor units of
  /// [currency].
  MoneyDivisionByZeroError({required this.minorUnits, required this.currency});

  @override
  String get message =>
      'Cannot divide ${moneyText(minorUnits: minorUnits, currency: currency)} by zero.';
}

/// A text or a number does not hold a finite decimal amount.
///
/// `Money.parse` throws it for a text such as `12,50`, `1.2.3` or an empty
/// one, and `Money.of` for a number that is not finite (`double.nan`,
/// `double.infinity`).
final class InvalidAmountError extends MoneyError {
  /// The text, or the number written as text, that holds no amount.
  final String text;

  /// An error for the amount written [text].
  InvalidAmountError(this.text);

  @override
  String get message =>
      "'$text' is not a decimal amount such as '19.99' or '-0.5'.";
}

/// A result has more minor units than a 64-bit integer can count, about
/// 92 million billion cents.
final class MoneyOverflowError extends MoneyError {
  /// The count of minor units the result would have had.
  final BigInt minorUnits;

  /// The currency of the result.
  final Currency currency;

  /// An error for a result of [minorUnits] minor units of [currency].
  MoneyOverflowError({required this.minorUnits, required this.currency});

  @override
  String get message =>
      '$minorUnits minor units of ${currency.code} do not fit in an integer.';
}

/// The ratios given to `Money.allocate` share nothing: the list is empty,
/// holds a negative ratio or adds up to zero.
final class InvalidRatiosError extends MoneyError {
  /// The ratios that were given, in their order.
  final List<int> ratios;

  /// An error for the ratios [ratios].
  InvalidRatiosError(this.ratios);

  @override
  String get message =>
      'Cannot allocate by $ratios: the ratios must not be negative and must '
      'add up to more than 0.';
}

/// `Money.split` was asked for fewer than one part.
final class InvalidPartsError extends MoneyError {
  /// The count of parts that was asked.
  final int parts;

  /// An error for a split in [parts] parts.
  InvalidPartsError(this.parts);

  @override
  String get message => 'Cannot split in $parts parts: at least 1 is needed.';
}
