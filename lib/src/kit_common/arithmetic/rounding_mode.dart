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

/// How an amount that falls between two minor units is brought to one of
/// them.
///
/// A price in euros counts whole cents, so 10.00 EUR times 0.155 (1.55 EUR)
/// is exact, but 1.00 EUR divided by 3 (0.3333... EUR) has to become 0.33
/// or 0.34. Each mode picks one of the two neighbours, and the choice
/// matters: rounding every half up adds a cent to the books one time in
/// two hundred, which is why [halfEven] is the default of `Money`.
///
/// The table shows each mode on amounts of a currency without decimals:
///
/// | Mode | 2.5 | 3.5 | 2.4 | 2.6 | -2.5 | -2.4 |
/// | --- | --- | --- | --- | --- | --- | --- |
/// | [halfUp] | 3 | 4 | 2 | 3 | -3 | -2 |
/// | [halfDown] | 2 | 3 | 2 | 3 | -2 | -2 |
/// | [halfEven] | 2 | 4 | 2 | 3 | -2 | -2 |
/// | [up] | 3 | 4 | 3 | 3 | -3 | -3 |
/// | [down] | 2 | 3 | 2 | 2 | -2 | -2 |
/// | [ceiling] | 3 | 4 | 3 | 3 | -2 | -2 |
/// | [floor] | 2 | 3 | 2 | 2 | -3 | -3 |
///
/// ```dart
/// Money.of(amount: 0.125, currency: .eur);                     // EUR 0.12, half to even
/// Money.of(amount: 0.125, currency: .eur, rounding: .halfUp);  // EUR 0.13
/// Money.of(amount: -0.125, currency: .eur, rounding: .halfUp); // EUR -0.13
/// ```
enum RoundingMode {
  /// To the nearest unit, and a half away from zero: 2.5 gives 3 and -2.5
  /// gives -3, as most people round by hand.
  halfUp,

  /// To the nearest unit, and a half toward zero: 2.5 gives 2 and -2.5
  /// gives -2.
  halfDown,

  /// To the nearest unit, and a half to the even neighbour: 2.5 gives 2,
  /// 3.5 gives 4 and -2.5 gives -2.
  ///
  /// It is the rounding of bankers: over many amounts the halves go up as
  /// often as down, so a total does not drift.
  halfEven,

  /// Away from zero whenever something is cut: 2.1 gives 3 and -2.1 gives
  /// -3.
  up,

  /// Toward zero, cutting what is left: 2.9 gives 2 and -2.9 gives -2.
  down,

  /// Toward positive infinity: 2.1 gives 3 and -2.9 gives -2.
  ceiling,

  /// Toward negative infinity: 2.9 gives 2 and -2.1 gives -3.
  floor;

  /// [numerator] divided by [denominator], brought to a whole number by
  /// this mode.
  ///
  /// Use it to round your own division of whole numbers the way `Money`
  /// rounds. [denominator] may be negative and must not be zero: dividing
  /// by zero throws an `IntegerDivisionByZeroException`.
  ///
  /// ```dart
  /// RoundingMode.halfEven.divide(numerator: BigInt.from(5), denominator: BigInt.two); // 2
  /// RoundingMode.halfUp.divide(numerator: BigInt.from(-5), denominator: BigInt.two);  // -3
  /// ```
  BigInt divide({required BigInt numerator, required BigInt denominator}) {
    final dividend = denominator.isNegative ? -numerator : numerator;
    final divisor = denominator.abs();
    final towardZero = dividend ~/ divisor;
    final remainder = dividend.remainder(divisor);
    if (remainder == BigInt.zero) return towardZero;
    final isNegative = dividend.isNegative;
    final awayFromZero = isNegative
        ? towardZero - BigInt.one
        : towardZero + BigInt.one;
    final fromHalf = (remainder.abs() * BigInt.two).compareTo(divisor);
    return switch (this) {
      .down => towardZero,
      .up => awayFromZero,
      .ceiling => isNegative ? towardZero : awayFromZero,
      .floor => isNegative ? awayFromZero : towardZero,
      .halfUp => fromHalf >= 0 ? awayFromZero : towardZero,
      .halfDown => fromHalf > 0 ? awayFromZero : towardZero,
      .halfEven =>
        fromHalf > 0 || (fromHalf == 0 && towardZero.isOdd)
            ? awayFromZero
            : towardZero,
    };
  }
}
