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

import 'relative.dart';

/// A function that builds a measure of [value] in [unit].
typedef MeasureBuilder<Q, U> = Q Function(num value, U unit);

/// A function that reads a measure from [text].
typedef MeasureParser<Q> = Q Function(String text);

/// The values every family test converts, from tiny to large, negative and
/// zero included.
const List<double> familyValues = [
  0,
  1,
  -1,
  0.1,
  2.5,
  1234.5678,
  -98765.4321,
  1e-6,
  1e9,
];

/// Registers the tests every linear quantity passes: each unit round trips
/// through each other unit, reads back exactly in its own unit, is equal to
/// itself converted, and is ordered by its amount.
void testFamily<Q extends Quantity<Q, U>, U extends ScaledUnit>({
  required String name,
  required List<U> units,
  required MeasureBuilder<Q, U> build,
  required MeasureParser<Q> parse,
}) {
  group('$name family', () {
    for (final from in units) {
      for (final to in units) {
        test('${from.symbol} round trips through ${to.symbol}', () {
          // Arrange
          final measures = [
            for (final value in familyValues) build(value, from),
          ];

          // Act
          final back = [
            for (final measure in measures) measure.toUnit(to).inUnit(from),
          ];

          // Assert
          for (var index = 0; index < familyValues.length; index++) {
            expect(back[index], closeToRelative(expected: familyValues[index]));
          }
        });
      }

      test('${from.symbol} reads back exactly in its own unit', () {
        // Arrange
        final measures = [for (final value in familyValues) build(value, from)];

        // Act
        final values = [for (final measure in measures) measure.inUnit(from)];

        // Assert
        expect(values, familyValues);
      });

      test('${from.symbol} is one of its unit in the base unit', () {
        // Arrange
        final one = build(1, from);

        // Act
        final base = one.baseValue;

        // Assert
        expect(base, from.factor);
      });

      test('${from.symbol} writes its symbol after the number', () {
        // Arrange
        final text = '2.5 ${from.symbol}';

        // Act
        final measure = build(2.5, from);

        // Assert
        expect(measure.toString(), text);
      });

      test('${from.symbol} is read back from its symbol and every name', () {
        // Arrange
        final texts = [
          '2 ${from.symbol}',
          for (final name in from.names) '2 $name',
        ];

        // Act
        final measures = [for (final text in texts) parse(text)];

        // Assert
        for (final measure in measures) {
          expect(measure.unit, from);
          expect(measure.value, 2);
        }
      });
    }

    test('every unit has a distinct symbol', () {
      // Arrange
      final symbols = [for (final unit in units) unit.symbol];

      // Act
      final distinct = symbols.toSet();

      // Assert
      expect(distinct, hasLength(symbols.length));
    });

    test('equal amounts in two units are equal, with one hash code', () {
      // Arrange
      final first = build(3, units.first);
      final converted = first.toUnit(units.first);

      // Act
      final same = first == converted;

      // Assert
      expect(same, isTrue);
      expect(first.hashCode, converted.hashCode);
      expect(first.compareTo(converted), 0);
    });

    test('a sorted list follows the amounts across units', () {
      // Arrange
      final measures = [for (final unit in units.reversed) build(1, unit)];

      // Act
      final sorted = [...measures]..sort();

      // Assert
      for (var index = 1; index < sorted.length; index++) {
        expect(
          sorted[index - 1].baseValue,
          lessThanOrEqualTo(sorted[index].baseValue),
        );
      }
    });
  });
}
