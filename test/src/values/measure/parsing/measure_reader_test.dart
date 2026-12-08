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
import 'package:fiber_app/src/values/measure/parsing/measure_reader.dart';
import 'package:fiber_app/src/values/measure/parsing/parse_outcome.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final reader = MeasureReader<Length, LengthUnit>(
    units: LengthUnit.values,
    build: (value, unit) => Length.of(value: value, unit: unit),
  );

  test('builds the measure a text holds', () {
    // Arrange
    const text = ' 12.5 km ';

    // Act
    final length = reader.parse(text);

    // Assert
    expect(length.value, 12.5);
    expect(length.unit, LengthUnit.kilometer);
  });

  test('finds a unit as written before folding its case', () {
    // Arrange
    const texts = ['3 mm', '3 MM', '3 Kilometres'];

    // Act
    final units = [for (final text in texts) reader.parse(text).unit];

    // Assert
    expect(units, [
      LengthUnit.millimeter,
      LengthUnit.millimeter,
      LengthUnit.kilometer,
    ]);
  });

  test('throws the error of a text that holds no measure', () {
    // Arrange
    const texts = ['km', '1,000 m', '12 parsecs', '1e400 m'];

    // Act
    final errors = [
      for (final text in texts)
        switch (reader.read(text)) {
          ParseFailure(:final error) => error.runtimeType,
          ParsedMeasure() => null,
        },
    ];

    // Assert
    expect(errors, [
      MalformedMeasureError,
      MalformedMeasureError,
      UnknownUnitError,
      NonFiniteMeasureError,
    ]);
    expect(() => reader.parse('12 parsecs'), throwsA(isA<UnknownUnitError>()));
  });

  test('gives null instead of an error to tryParse', () {
    // Arrange
    const texts = ['km', '12 parsecs', ''];

    // Act
    final lengths = [for (final text in texts) reader.tryParse(text)];

    // Assert
    expect(lengths, everyElement(isNull));
  });
}
