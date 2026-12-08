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

/// A mistake in how the app calls `format`, thrown at once instead of a
/// text that would look right in one language and wrong in another.
///
/// Each case is a subclass, so a test can expect the one it provokes:
///
/// ```dart
/// expect(
///   () => Format.number.decimal(value: 1.5, digits: -1),
///   throwsA(isA<InvalidDigitsError>()),
/// );
/// ```
sealed class FormatError extends Error {
  FormatError();

  /// What went wrong and how to fix it, in English, for a log or a
  /// debugger.
  String get message;

  @override
  String toString() => message;
}

/// A count of decimals outside 0 to [maxDigits] was asked.
///
/// Beyond 15 decimals a `double` holds no more digits, and the text would
/// show figures that were never in the number, so the call is refused.
final class InvalidDigitsError extends FormatError {
  /// The count of decimals that was asked.
  final int digits;

  /// The most decimals a helper writes, 15.
  static const int maxDigits = 15;

  /// An error for the count of decimals [digits].
  InvalidDigitsError(this.digits);

  @override
  String get message =>
      'Cannot write $digits decimals: digits must be between 0 and '
      '$maxDigits.';
}

/// A duration was asked with fewer than one unit.
final class InvalidMaxUnitsError extends FormatError {
  /// The count of units that was asked.
  final int maxUnits;

  /// An error for the count of units [maxUnits].
  InvalidMaxUnitsError(this.maxUnits);

  @override
  String get message =>
      'Cannot write a duration in $maxUnits units: maxUnits must be at '
      'least 1.';
}

/// A date before the year 1 was formatted.
///
/// Such a year would be written without its sign or era, so the year -500
/// would show as 500, a date fifteen centuries off. The date is refused
/// rather than written wrong.
final class UnsupportedYearError extends FormatError {
  /// The date that was formatted.
  final DateTime date;

  /// An error for the date [date].
  UnsupportedYearError(this.date);

  @override
  String get message =>
      'Cannot write the year ${date.year}: dates are written from the year 1 '
      'on, since intl drops the sign and the era of earlier years.';
}
