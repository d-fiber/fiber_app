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
  group('arithmetic', () {
    test('a sum in one unit stays in that unit, exactly', () {
      // Arrange
      final first = Mass.kilograms(0.5);
      final second = Mass.kilograms(0.25);

      // Act
      final sum = first + second;

      // Assert
      expect(sum.unit, MassUnit.kilogram);
      expect(sum.value, 0.75);
    });

    test('a sum across units takes the unit of the left measure', () {
      // Arrange
      final left = Length.kilometers(1.5);
      final right = Length.meters(250);

      // Act
      final sum = left + right;

      // Assert
      expect(sum.unit, LengthUnit.kilometer);
      expect(sum.value, 1.75);
    });

    test('a difference can be negative', () {
      // Arrange
      final left = Length.meters(1);

      // Act
      final difference = left - Length.meters(3);

      // Assert
      expect(difference, Length.meters(-2));
      expect(difference.isNegative, isTrue);
    });

    test('the opposite and abs flip and drop the sign', () {
      // Arrange
      final measure = Volume.liters(2);

      // Act
      final opposite = -measure;

      // Assert
      expect(opposite.value, -2);
      expect(opposite.abs(), measure);
      expect(measure.abs(), same(measure));
    });

    test('times and divided by a number keep the unit', () {
      // Arrange
      final measure = Area.hectares(3);

      // Act
      final product = measure * 2;
      final quotient = measure / 4;

      // Assert
      expect(product, Area.hectares(6));
      expect(quotient, Area.hectares(0.75));
    });

    test('divided by zero throws a MeasureDivisionByZeroError', () {
      // Arrange
      final measure = Length.meters(3);

      // Act
      Length divide() => measure / 0;

      // Assert
      expect(
        divide,
        throwsA(
          isA<MeasureDivisionByZeroError>().having(
            (error) => error.measure,
            'measure',
            '3 m',
          ),
        ),
      );
    });

    test('a ratio of two measures is a plain number', () {
      // Arrange
      final whole = Length.kilometers(1);

      // Act
      final ratio = whole.ratio(Length.meters(250));

      // Assert
      expect(ratio, 4);
    });

    test('a ratio to zero throws a MeasureDivisionByZeroError', () {
      // Arrange
      final whole = Length.kilometers(1);

      // Act
      double ratio() => whole.ratio(Length.zero);

      // Assert
      expect(ratio, throwsA(isA<MeasureDivisionByZeroError>()));
    });

    test('a product past the largest double throws NonFiniteMeasureError', () {
      // Arrange
      final huge = Length.meters(1e308);

      // Act
      Length overflow() => huge * 10;

      // Assert
      expect(overflow, throwsA(isA<NonFiniteMeasureError>()));
    });

    test('a factor that is not finite throws NonFiniteMeasureError', () {
      // Arrange
      final measure = Mass.grams(1);

      // Act
      Mass product() => measure * double.nan;

      // Assert
      expect(product, throwsA(isA<NonFiniteMeasureError>()));
    });

    test('a measure built from NaN or infinity throws', () {
      // Arrange
      final values = [double.nan, double.infinity, double.negativeInfinity];

      // Act
      final builders = [for (final value in values) () => Length.meters(value)];

      // Assert
      for (final build in builders) {
        expect(build, throwsA(isA<NonFiniteMeasureError>()));
      }
    });

    test('a conversion past the largest double throws', () {
      // Arrange
      final far = Length.miles(1e305);

      // Act
      Length convert() => far.toUnit(.nanometer);

      // Assert
      expect(convert, throwsA(isA<NonFiniteMeasureError>()));
    });

    test('sum adds a list in the unit of its first measure', () {
      // Arrange
      final lengths = [
        Length.meters(1),
        Length.kilometers(1),
        Length.meters(2),
      ];

      // Act
      final total = Length.sum(lengths);

      // Assert
      expect(total.unit, LengthUnit.meter);
      expect(total.value, 1003);
    });

    test('sum of nothing is zero', () {
      // Arrange
      const lengths = <Length>[];

      // Act
      final total = Length.sum(lengths);

      // Assert
      expect(total, Length.zero);
      expect(total.isZero, isTrue);
    });

    test('0.1 + 0.2 kilograms read in kilograms stays a double sum', () {
      // Arrange
      final first = Mass.kilograms(0.1);

      // Act
      final sum = first + Mass.kilograms(0.2);

      // Assert
      expect(sum.value, 0.1 + 0.2);
      expect(sum.roundTo(step: Mass.grams(1)), Mass.grams(300));
    });
  });

  group('comparison', () {
    test('measures compare by their amount across units', () {
      // Arrange
      final kilometer = Length.kilometers(1);
      final mile = Length.miles(1);

      // Act
      final less = kilometer < mile;

      // Assert
      expect(less, isTrue);
      expect(kilometer <= mile, isTrue);
      expect(kilometer > mile, isFalse);
      expect(kilometer >= mile, isFalse);
      expect(kilometer.compareTo(mile), -1);
      expect(mile.compareTo(kilometer), 1);
    });

    test('equal amounts in two units are equal with one hash code', () {
      // Arrange
      final kilometer = Length.kilometers(1);
      final meters = Length.meters(1000);

      // Act
      final equal = kilometer == meters;

      // Assert
      expect(equal, isTrue);
      expect(kilometer.hashCode, meters.hashCode);
      expect(kilometer.compareTo(meters), 0);
      expect({kilometer, meters}, hasLength(1));
    });

    test('zero and negative zero are equal, hashed and ordered alike', () {
      // Arrange
      final zero = Length.meters(0);
      final negative = Length.meters(-0.0);

      // Act
      final equal = zero == negative;

      // Assert
      expect(equal, isTrue);
      expect(zero.hashCode, negative.hashCode);
      expect(zero.compareTo(negative), 0);
      expect(negative.toString(), '0 m');
    });

    test('measures of two quantities with the same number are not equal', () {
      // Arrange
      final Object length = Length.meters(1);
      final Object area = Area.squareMeters(1);

      // Act
      final equal = length == area;

      // Assert
      expect(equal, isFalse);
    });

    test('min, max and clamp pick a measure by its amount', () {
      // Arrange
      final low = Mass.grams(500);
      final high = Mass.kilograms(2);
      final middle = Mass.pounds(2);

      // Act
      final smallest = high.min(low);
      final largest = low.max(high);

      // Assert
      expect(smallest, same(low));
      expect(largest, same(high));
      expect(middle.clamp(lower: low, upper: high), same(middle));
      expect(Mass.grams(1).clamp(lower: low, upper: high), same(low));
      expect(Mass.tonnes(1).clamp(lower: low, upper: high), same(high));
      expect(middle.clamp(lower: high, upper: low), same(low));
    });

    test('isCloseTo accepts a gap up to the tolerance', () {
      // Arrange
      final mile = Length.miles(1);

      // Act
      final close = mile.isCloseTo(
        other: Length.meters(1609.3),
        tolerance: Length.meters(1),
      );

      // Assert
      expect(close, isTrue);
      expect(
        mile.isCloseTo(other: Length.meters(1600), tolerance: Length.meters(1)),
        isFalse,
      );
    });

    test('isZero, isNegative and isPositive read the sign', () {
      // Arrange
      final measures = [Power.watts(-1), Power.watts(0), Power.watts(1)];

      // Act
      final signs = [
        for (final measure in measures)
          [measure.isNegative, measure.isZero, measure.isPositive],
      ];

      // Assert
      expect(signs, [
        [true, false, false],
        [false, true, false],
        [false, false, true],
      ]);
    });
  });

  group('toString', () {
    test('a whole value is written without decimals', () {
      // Arrange
      final measure = Length.feet(3);

      // Act
      final text = measure.toString();

      // Assert
      expect(text, '3 ft');
    });

    test('a decimal value keeps its decimals', () {
      // Arrange
      final measure = Pressure.bars(2.2);

      // Act
      final text = '$measure';

      // Assert
      expect(text, '2.2 bar');
    });

    test('a value from 10^15 is written as Dart writes a double', () {
      // Arrange
      final measure = Length.meters(1e21);

      // Act
      final text = '$measure';

      // Assert
      expect(text, '1e+21 m');
    });
  });

  group('Angle', () {
    test('normalized brings an angle within one turn', () {
      // Arrange
      final angles = [
        Angle.degrees(-90),
        Angle.degrees(450),
        Angle.degrees(360),
      ];

      // Act
      final normalized = [for (final angle in angles) angle.normalized().value];

      // Assert
      expect(normalized, [270, 90, 0]);
    });

    test('normalized keeps the unit of the angle', () {
      // Arrange
      final angle = Angle.turns(2.25);

      // Act
      final normalized = angle.normalized();

      // Assert
      expect(normalized.unit, AngleUnit.turn);
      expect(normalized.value, 0.25);
    });
  });
}
