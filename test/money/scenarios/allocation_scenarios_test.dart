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
import 'package:flutter_test/flutter_test.dart';

import '../support/exact_rounding.dart';

const int _rounds = 5000;

BigInt _total(List<Money> shares) => shares.fold(
  BigInt.zero,
  (total, share) => total + BigInt.from(share.minorUnits),
);

List<int> _randomRatios(Random random) {
  final ratios = List<int>.generate(
    1 + random.nextInt(8),
    (_) => random.nextInt(5) == 0 ? 0 : random.nextInt(1000),
  );
  if (ratios.every((ratio) => ratio == 0)) {
    ratios[0] = 1;
  }
  return ratios;
}

void main() {
  test('allocate always keeps the total', () {
    // Arrange
    final random = Random(1);
    final lost = <String>[];

    // Act
    for (var round = 0; round < _rounds; round++) {
      final amount = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final ratios = _randomRatios(random);
      if (_total(amount.allocate(ratios)) != BigInt.from(amount.minorUnits)) {
        lost.add('$amount by $ratios');
      }
    }

    // Assert
    expect(lost, isEmpty);
  });

  test('allocate never gives a negative share of a positive amount', () {
    // Arrange
    final random = Random(2);
    final negative = <String>[];

    // Act
    for (var round = 0; round < _rounds; round++) {
      final amount = Money.minor(
        minorUnits: randomMinorUnits(random).abs(),
        currency: .eur,
      );
      final ratios = _randomRatios(random);
      if (amount.allocate(ratios).any((share) => share.isNegative)) {
        negative.add('$amount by $ratios');
      }
    }

    // Assert
    expect(negative, isEmpty);
  });

  test('every share is less than a minor unit from its exact part', () {
    // Arrange
    final random = Random(3);
    final unfair = <String>[];

    // Act
    for (var round = 0; round < _rounds; round++) {
      final amount = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final ratios = _randomRatios(random);
      final sum = BigInt.from(ratios.fold(0, (sum, ratio) => sum + ratio));
      final shares = amount.allocate(ratios);
      for (var index = 0; index < ratios.length; index++) {
        final exact =
            BigInt.from(amount.minorUnits) * BigInt.from(ratios[index]);
        final gap = BigInt.from(shares[index].minorUnits) * sum - exact;
        if (gap.abs() >= sum) {
          unfair.add('$amount by $ratios, share $index');
        }
      }
    }

    // Assert
    expect(unfair, isEmpty);
  });

  test('a share whose ratio is zero gets nothing', () {
    // Arrange
    final random = Random(4);
    final paid = <String>[];

    // Act
    for (var round = 0; round < _rounds; round++) {
      final amount = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final ratios = _randomRatios(random);
      final shares = amount.allocate(ratios);
      for (var index = 0; index < ratios.length; index++) {
        if (ratios[index] == 0 && !shares[index].isZero) {
          paid.add('$amount by $ratios');
        }
      }
    }

    // Assert
    expect(paid, isEmpty);
  });

  test('the left over cents go to the shares that lost the most', () {
    // Arrange
    const amount = Money.minor(minorUnits: 5, currency: Currency.eur);

    // Act
    final shares = amount.allocate([1, 1, 98]);

    // Assert
    expect(shares, const [
      Money.minor(minorUnits: 0, currency: Currency.eur),
      Money.minor(minorUnits: 0, currency: Currency.eur),
      Money.minor(minorUnits: 5, currency: Currency.eur),
    ]);
  });

  test('a tie gives the left over cent to the earlier share', () {
    // Arrange
    const amount = Money.minor(minorUnits: 1000, currency: Currency.eur);

    // Act
    final shares = amount.allocate([1, 1, 1]);

    // Assert
    expect(shares.map((share) => share.minorUnits), [334, 333, 333]);
  });

  test('split keeps the total and differs by one minor unit at most', () {
    // Arrange
    final random = Random(5);
    final wrong = <String>[];

    // Act
    for (var round = 0; round < _rounds; round++) {
      final amount = Money.minor(
        minorUnits: randomMinorUnits(random),
        currency: .eur,
      );
      final parts = 1 + random.nextInt(12);
      final shares = amount.split(parts);
      final units = shares.map((share) => share.minorUnits);
      if (_total(shares) != BigInt.from(amount.minorUnits) ||
          units.reduce(max) - units.reduce(min) > 1) {
        wrong.add('$amount in $parts');
      }
    }

    // Assert
    expect(wrong, isEmpty);
  });

  test('ratios whose sum passes the largest int still allocate', () {
    // Arrange
    const amount = Money.minor(minorUnits: 100, currency: Currency.eur);
    const largest = 9223372036854775807;

    // Act
    final shares = amount.allocate([largest, largest]);

    // Assert
    expect(shares, const [
      Money.minor(minorUnits: 50, currency: Currency.eur),
      Money.minor(minorUnits: 50, currency: Currency.eur),
    ]);
  });

  test('the largest amount allocates without overflow', () {
    // Arrange
    const amount = Money.minor(
      minorUnits: 9223372036854775807,
      currency: Currency.eur,
    );

    // Act
    final shares = amount.allocate([1, 1, 1]);

    // Assert
    expect(_total(shares), BigInt.parse('9223372036854775807'));
  });

  test('a million parts split one cent', () {
    // Arrange
    const amount = Money.minor(minorUnits: 1, currency: Currency.eur);

    // Act
    final shares = amount.split(1000000);

    // Assert
    expect(shares.where((share) => !share.isZero), hasLength(1));
    expect(shares.first, amount);
  });
}
