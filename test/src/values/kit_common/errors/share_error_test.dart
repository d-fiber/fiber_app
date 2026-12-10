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
  test('an amount and a measure shared by bad ratios throw the same error', () {
    // Arrange
    final bill = Money.of(amount: 10, currency: .eur);
    final mass = Mass.kilograms(10);
    final error = isA<InvalidRatiosError>()
        .having((error) => error.ratios, 'ratios', const [0])
        .having(
          (error) => error.message,
          'message',
          'Cannot allocate by [0]: the ratios must not be negative and must add up to more than 0.',
        );

    // Act
    List<Money> allocateBill() => bill.allocate(const [0]);
    List<Mass> allocateMass() => mass.allocate(ratios: const [0], step: Mass.grams(1));

    // Assert
    expect(allocateBill, throwsA(error));
    expect(allocateMass, throwsA(error));
  });

  test('an amount and a measure split in no part throw the same error', () {
    // Arrange
    final bill = Money.of(amount: 10, currency: .eur);
    const shift = Duration(hours: 1);
    final error = isA<InvalidPartsError>()
        .having((error) => error.parts, 'parts', 0)
        .having((error) => error.message, 'message', 'Cannot split in 0 parts: at least 1 is needed.');

    // Act
    List<Money> splitBill() => bill.split(0);
    List<Duration> splitShift() => shift.split(0);

    // Assert
    expect(splitBill, throwsA(error));
    expect(splitShift, throwsA(error));
  });

  test('a share error belongs to neither the money nor the measure family', () {
    // Arrange
    final errors = <Error>[InvalidRatiosError(const []), InvalidPartsError(0)];

    // Act
    final kitSpecific = errors.where((error) => error is MoneyError || error is MeasureError).toList();

    // Assert
    expect(kitSpecific, isEmpty);
  });
}
