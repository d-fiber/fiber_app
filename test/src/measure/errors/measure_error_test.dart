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
  final errors = <MeasureError, String>{
    NonFiniteMeasureError(double.infinity): 'Infinity is not a finite measure.',
    MalformedMeasureError('12,5 km'):
        "'12,5 km' is not a number followed by a unit, such as '12.5 km'.",
    UnknownUnitError(text: '12 pc', unitText: 'pc'):
        "'pc' in '12 pc' is not a known unit.",
    MeasureDivisionByZeroError('3 m'): 'Cannot divide 3 m by zero.',
    InvalidStepError('0 m'):
        'Cannot round to a step of 0 m: it must be above 0.',
    InvalidMeasureRatiosError(const [0]):
        'Cannot allocate by [0]: the ratios must not be negative and must add '
        'up to more than 0.',
    InvalidMeasurePartsError(0):
        'Cannot split in 0 parts: at least 1 is needed.',
    BelowAbsoluteZeroError(-1):
        '-1.0 K is below absolute zero: a temperature is at least 0 K.',
    DataSizeOverflowError(BigInt.two.pow(64)):
        '18446744073709551616 bytes do not fit in an integer.',
    DurationOverflowError(1e300): '1e+300 seconds do not fit in a Duration.',
  };

  for (final MapEntry(key: error, value: message) in errors.entries) {
    test('${error.runtimeType} says what went wrong', () {
      // Arrange
      final expected = message;

      // Act
      final text = error.toString();

      // Assert
      expect(text, expected);
      expect(error.message, expected);
    });
  }

  test('every error is a MeasureError a caller can match', () {
    // Arrange
    final all = errors.keys;

    // Act
    final names = [
      for (final error in all)
        switch (error) {
          NonFiniteMeasureError() => 'non finite',
          MalformedMeasureError() => 'malformed',
          UnknownUnitError() => 'unknown unit',
          MeasureDivisionByZeroError() => 'division by zero',
          InvalidStepError() => 'step',
          InvalidMeasureRatiosError() => 'ratios',
          InvalidMeasurePartsError() => 'parts',
          BelowAbsoluteZeroError() => 'absolute zero',
          DataSizeOverflowError() => 'data size',
          DurationOverflowError() => 'duration',
        },
    ];

    // Assert
    expect(names.toSet(), hasLength(errors.length));
  });
}
