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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

BigInt _grams(List<Mass> shares) => shares.fold(
  BigInt.zero,
  (total, share) => total + BigInt.from(share.inUnit(.gram).round()),
);

void main() {
  test('split shares a weight in equal grams, the first taking the rest', () {
    // Arrange
    final weight = Mass.kilograms(1);

    // Act
    final shares = weight.split(parts: 3, step: Mass.grams(1));

    // Assert
    expect(shares, [Mass.grams(334), Mass.grams(333), Mass.grams(333)]);
    expect(shares.first.unit, MassUnit.gram);
  });

  test('allocate shares a weight by ratios', () {
    // Arrange
    final weight = Mass.kilograms(10);

    // Act
    final shares = weight.allocate(ratios: [2, 1, 1], step: Mass.grams(1));

    // Assert
    expect(shares, [Mass.grams(5000), Mass.grams(2500), Mass.grams(2500)]);
  });

  test('the leftover steps go to the shares that lost the most', () {
    // Arrange
    final weight = Mass.grams(5);

    // Act
    final shares = weight.allocate(ratios: [1, 1, 98], step: Mass.grams(1));

    // Assert
    expect(shares, [Mass.grams(0), Mass.grams(0), Mass.grams(5)]);
  });

  test('a negative measure shares into negative steps', () {
    // Arrange
    final weight = Mass.grams(-10);

    // Act
    final shares = weight.split(parts: 3, step: Mass.grams(1));

    // Assert
    expect(shares, [Mass.grams(-4), Mass.grams(-3), Mass.grams(-3)]);
  });

  test('a measure that is not whole steps is rounded first', () {
    // Arrange
    final weight = Mass.grams(10.6);

    // Act
    final shares = weight.split(parts: 2, step: Mass.grams(1));

    // Assert
    expect(shares, [Mass.grams(6), Mass.grams(5)]);
  });

  test('the shares of many weights add up to each weight in grams', () {
    // Arrange
    final weights = [for (var g = 1; g < 3000; g += 37) Mass.grams(g * 1.0)];

    // Act
    final shares = [
      for (final weight in weights)
        weight.allocate(ratios: [3, 5, 7, 0, 11], step: Mass.grams(1)),
    ];

    // Assert
    for (var index = 0; index < weights.length; index++) {
      expect(
        _grams(shares[index]),
        BigInt.from(weights[index].inUnit(.gram).round()),
      );
      expect(shares[index][3], Mass.grams(0));
    }
  });

  test('a split in steps of a tenth keeps exact decimals', () {
    // Arrange
    final length = Length.meters(1);

    // Act
    final shares = length.split(parts: 3, step: Length.meters(0.1));

    // Assert
    expect([for (final share in shares) share.value], [0.4, 0.3, 0.3]);
  });

  test('ratios that share nothing throw an InvalidMeasureRatiosError', () {
    // Arrange
    final weight = Mass.kilograms(1);

    // Act
    final calls = [
      () => weight.allocate(ratios: [], step: Mass.grams(1)),
      () => weight.allocate(ratios: [0, 0], step: Mass.grams(1)),
      () => weight.allocate(ratios: [1, -1], step: Mass.grams(1)),
    ];

    // Assert
    for (final call in calls) {
      expect(call, throwsA(isA<InvalidMeasureRatiosError>()));
    }
  });

  test('fewer than one part throws an InvalidMeasurePartsError', () {
    // Arrange
    final weight = Mass.kilograms(1);

    // Act
    List<Mass> split() => weight.split(parts: 0, step: Mass.grams(1));

    // Assert
    expect(
      split,
      throwsA(
        isA<InvalidMeasurePartsError>().having((e) => e.parts, 'parts', 0),
      ),
    );
  });

  test('a step of zero throws an InvalidStepError', () {
    // Arrange
    final weight = Mass.kilograms(1);

    // Act
    List<Mass> split() => weight.split(parts: 2, step: Mass.zero);

    // Assert
    expect(split, throwsA(isA<InvalidStepError>()));
  });
}
