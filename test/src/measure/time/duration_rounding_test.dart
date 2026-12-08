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

void main() {
  test('roundTo rounds to the nearest five minutes', () {
    // Arrange
    const durations = [
      Duration(minutes: 22),
      Duration(minutes: 22, seconds: 30),
      Duration(minutes: 23),
      Duration(minutes: 27, seconds: 30),
    ];

    // Act
    final rounded = [
      for (final duration in durations)
        duration.roundTo(step: const Duration(minutes: 5)),
    ];

    // Assert
    expect(rounded, const [
      Duration(minutes: 20),
      Duration(minutes: 20),
      Duration(minutes: 25),
      Duration(minutes: 30),
    ]);
  });

  test('roundTo bills by the started quarter of an hour', () {
    // Arrange
    const worked = Duration(minutes: 61);

    // Act
    final billed = worked.roundTo(
      step: const Duration(minutes: 15),
      rounding: .up,
    );

    // Assert
    expect(billed, const Duration(minutes: 75));
  });

  test('roundTo of a negative duration follows the mode', () {
    // Arrange
    const duration = Duration(minutes: -7, seconds: -30);

    // Act
    final halfUp = duration.roundTo(
      step: const Duration(minutes: 5),
      rounding: .halfUp,
    );
    final ceiling = duration.roundTo(
      step: const Duration(minutes: 5),
      rounding: .ceiling,
    );

    // Assert
    expect(halfUp, const Duration(minutes: -10));
    expect(ceiling, const Duration(minutes: -5));
  });

  test('roundTo a step of zero or below throws an InvalidStepError', () {
    // Arrange
    const duration = Duration(minutes: 7);

    // Act
    final calls = [
      () => duration.roundTo(step: Duration.zero),
      () => duration.roundTo(step: const Duration(minutes: -5)),
    ];

    // Assert
    for (final call in calls) {
      expect(call, throwsA(isA<InvalidStepError>()));
    }
  });

  test('split keeps every microsecond', () {
    // Arrange
    const hour = Duration(hours: 1);

    // Act
    final shares = hour.split(7);

    // Assert
    expect(shares.fold(Duration.zero, (total, share) => total + share), hour);
    expect(shares.first.inMicroseconds - shares.last.inMicroseconds, 1);
  });

  test('allocate shares by ratios', () {
    // Arrange
    const shift = Duration(hours: 8);

    // Act
    final shares = shift.allocate([3, 1]);

    // Assert
    expect(shares, const [Duration(hours: 6), Duration(hours: 2)]);
    expect(
      () => shift.allocate([0]),
      throwsA(isA<InvalidMeasureRatiosError>()),
    );
    expect(() => shift.split(0), throwsA(isA<InvalidMeasurePartsError>()));
  });
}
