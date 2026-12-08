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

import 'package:fiber_app/src/format/numbers/writing/number_format_writing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

void main() {
  final english = NumberFormat.decimalPatternDigits(
    locale: 'en',
    decimalDigits: 1,
  );

  test('writes a negative number that rounds to zero without its sign', () {
    // Arrange
    const value = -0.01;

    // Act
    final text = english.writeNumber(value: value, digits: 1);

    // Assert
    expect(text, '0.0');
  });

  test('writes a double past the range of an int in scientific notation', () {
    // Arrange
    const value = -1.5e25;

    // Act
    final text = english.writeNumber(value: value, digits: 1);

    // Assert
    expect(text, '-1.5E25');
  });

  test('puts the affixes of a negative or a positive number around it', () {
    // Arrange
    const core = '12';

    // Act
    final texts = [
      english.affixed(core: core, isNegative: true),
      english.affixed(core: core, isNegative: false),
    ];

    // Assert
    expect(texts, ['-12', '12']);
  });

  test('rounds the mantissa of a scientific number to three decimals', () {
    // Arrange
    const value = 9.9996e30;

    // Act
    final text = english.scientific(value);

    // Assert
    expect(text, '1E31');
  });
}
