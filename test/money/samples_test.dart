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

import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/samples.dart';

void main() {
  const samples = Samples();

  test('creating', () {
    // Arrange
    final sample = samples.creating;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['EUR 19.99', 'EUR 19.99']);
  });

  test('currencies', () {
    // Arrange
    final sample = samples.currencies;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['EUR 12.34 (2 digits)', 'JPY 1234 (0 digits)', 'KWD 1.234 (3 digits)']);
  });

  test('exact sum', () {
    // Arrange
    final sample = samples.exactSum;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['EUR 0.30', 'true']);
  });

  test('rounding', () {
    // Arrange
    final sample = samples.rounding;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['EUR 0.62', 'EUR 0.63', 'EUR 0.34', 'EUR 4.00']);
  });

  test('sharing', () {
    // Arrange
    final sample = samples.sharing;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['EUR 3.34 + EUR 3.33 + EUR 3.33', 'EUR 5.00 + EUR 2.50 + EUR 2.50']);
  });

  test('sum', () {
    // Arrange
    final sample = samples.sum;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['EUR 10.00', 'JPY 0']);
  });

  test('comparison', () {
    // Arrange
    final sample = samples.comparison;

    // Act
    final lines = sample();

    // Assert
    expect(lines, ['true', 'EUR 7.40', 'EUR 4.20 < EUR 7.40']);
  });

  test('mixed currencies', () {
    // Arrange
    final sample = samples.mixedCurrencies;

    // Act
    final throwsMismatch = throwsA(
      isA<CurrencyMismatchError>().having(
        (error) => error.message,
        'message',
        'Cannot combine EUR with USD: both amounts must be in the same currency.',
      ),
    );

    // Assert
    expect(sample, throwsMismatch);
  });
}
