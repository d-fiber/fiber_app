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

import 'dart:math';

import 'package:fiber_app/fiber_app.dart';

/// [numerator] divided by [denominator] and brought to a whole number by
/// [rounding], computed from the floor of the quotient and twice the
/// remainder, a way independent of the one `Money` uses, so that a test
/// can check every operation against it.
BigInt exactRounding({
  required BigInt numerator,
  required BigInt denominator,
  required RoundingMode rounding,
}) {
  var top = numerator;
  var bottom = denominator;
  if (bottom.isNegative) {
    top = -top;
    bottom = -bottom;
  }
  final floor = top.isNegative
      ? -((-top + bottom - BigInt.one) ~/ bottom)
      : top ~/ bottom;
  final remainder = top - floor * bottom;
  if (remainder == BigInt.zero) return floor;
  final ceiling = floor + BigInt.one;
  final twice = remainder * BigInt.two;
  final isAboveHalf = twice > bottom;
  final isHalf = twice == bottom;
  return switch (rounding) {
    .floor => floor,
    .ceiling => ceiling,
    .down => top.isNegative ? ceiling : floor,
    .up => top.isNegative ? floor : ceiling,
    .halfUp => isAboveHalf || (isHalf && !top.isNegative) ? ceiling : floor,
    .halfDown => isAboveHalf || (isHalf && top.isNegative) ? ceiling : floor,
    .halfEven => isAboveHalf || (isHalf && floor.isOdd) ? ceiling : floor,
  };
}

/// A factor with at most four decimals, held both as the `double` a caller
/// passes and as the exact fraction [unscaled] over [denominator].
final class ExactFactor {
  /// The digits of the factor, its decimal point left out.
  final int unscaled;

  /// What [unscaled] is divided by.
  final BigInt denominator;

  /// The factor as a `double`, read back by `Money` as the shortest decimal
  /// that gives it, which is the exact fraction.
  final double value;

  /// The factor [unscaled] divided by ten to the power [scale].
  ExactFactor({required this.unscaled, required int scale})
    : denominator = BigInt.from(10).pow(scale),
      value = unscaled / pow(10, scale);

  /// A random factor from -100 to 100 with up to four decimals.
  factory ExactFactor.random(Random random) => ExactFactor(
    unscaled: random.nextInt(2000001) - 1000000,
    scale: random.nextInt(5),
  );
}

/// A random count of minor units: small, around 2^31, around 2^52, or
/// cents of everyday prices, each a quarter of the time, either sign.
int randomMinorUnits(Random random) {
  final sign = random.nextBool() ? 1 : -1;
  return switch (random.nextInt(4)) {
    0 => random.nextInt(1000) * sign,
    1 => random.nextInt(1 << 32) * sign,
    2 => (random.nextInt(1 << 32) << 20) * sign,
    _ => random.nextInt(100000),
  };
}
