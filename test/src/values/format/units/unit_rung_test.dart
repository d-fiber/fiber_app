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

import 'package:fiber_app/src/values/format/units/unit_rung.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('holds a measure that stays under the next rung once rounded', () {
    // Arrange
    const rung = UnitRung(
      unit: .milliliter,
      value: 999.4,
      digits: 0,
      next: 1000,
    );

    // Act
    final holds = rung.holdsTheMeasure;

    // Assert
    expect(holds, isTrue);
  });

  test('passes a measure that rounds up to the next rung', () {
    // Arrange
    const rung = UnitRung(
      unit: .milliliter,
      value: 999.6,
      digits: 0,
      next: 1000,
    );

    // Act
    final holds = rung.holdsTheMeasure;

    // Assert
    expect(holds, isFalse);
  });

  test('the top rung holds any measure', () {
    // Arrange
    const rung = UnitRung(unit: .cubicMeter, value: 1000000, digits: 1);

    // Act
    final holds = rung.holdsTheMeasure;

    // Assert
    expect(holds, isTrue);
  });

  test('rounds the magnitude to the decimals shown', () {
    // Arrange
    const values = [-2.449, 2.45, double.infinity, 1e300];

    // Act
    final magnitudes = [
      for (final value in values) roundedMagnitude(value: value, digits: 1),
    ];

    // Assert
    expect(magnitudes, [2.4, 2.5, double.infinity, 1e300]);
  });
}
