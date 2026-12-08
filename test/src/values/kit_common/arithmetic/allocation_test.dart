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

import 'package:fiber_app/src/values/kit_common/arithmetic/allocation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('gives the units left over to the earliest shares on a tie', () {
    // Arrange
    final thirds = Allocation.tryOf([1, 1, 1]);

    // Act
    final shares = thirds?.share(BigInt.from(1000));

    // Assert
    expect(shares, [BigInt.from(334), BigInt.from(333), BigInt.from(333)]);
  });

  test('gives the units left over to the shares that lost the most', () {
    // Arrange
    final allocation = Allocation.tryOf([1, 2]);

    // Act
    final shares = allocation?.share(BigInt.from(5));

    // Assert
    expect(shares, [BigInt.two, BigInt.from(3)]);
  });

  test('shares a negative total toward the same signs', () {
    // Arrange
    final thirds = Allocation.tryOf([1, 1, 1]);

    // Act
    final shares = thirds?.share(BigInt.from(-100));

    // Assert
    expect(shares, [BigInt.from(-34), BigInt.from(-33), BigInt.from(-33)]);
  });

  test('never loses or creates a unit', () {
    // Arrange
    final allocation = Allocation.tryOf([7, 0, 3, 11, 5]);
    final totals = [for (var total = -50; total <= 50; total++) total];

    // Act
    final sums = [
      for (final total in totals)
        allocation
            ?.share(BigInt.from(total))
            .fold(BigInt.zero, (sum, share) => sum + share)
            .toInt(),
    ];

    // Assert
    expect(sums, totals);
  });

  test('gives nothing to a share whose ratio is zero', () {
    // Arrange
    final allocation = Allocation.tryOf([1, 0, 1]);

    // Act
    final shares = allocation?.share(BigInt.from(3));

    // Assert
    expect(shares?[1], BigInt.zero);
  });

  test('refuses ratios that share nothing', () {
    // Arrange
    const refused = [
      <int>[],
      [0, 0],
      [3, -1],
    ];

    // Act
    final allocations = [
      for (final ratios in refused) Allocation.tryOf(ratios),
    ];

    // Assert
    expect(allocations, everyElement(isNull));
  });
}
