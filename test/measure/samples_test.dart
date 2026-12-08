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

import 'package:flutter_test/flutter_test.dart';

import 'support/samples.dart';

void main() {
  const samples = Samples();

  test('conversions', () {
    // Arrange
    final sample = samples.conversions;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['1.609344', '69.8', '3.785411784 / 4.54609']);
  });

  test('derived measures', () {
    // Arrange
    final sample = samples.derived;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['60 km/h', '1:30:00.000000']);
  });

  test('rounding and sharing', () {
    // Arrange
    final sample = samples.rounding;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['2.5 kg', '754 g + 753 g + 753 g']);
  });

  test('parsing', () {
    // Arrange
    final sample = samples.parsing;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['12.5 km', '71 in', 'null']);
  });
}
