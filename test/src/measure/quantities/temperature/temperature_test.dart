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

import '../../../../measure/support/relative.dart';

void main() {
  test('reference points convert between the four scales', () {
    // Arrange
    final freezing = Temperature.celsius(0);
    final boiling = Temperature.celsius(100);

    // Act
    final values = [
      freezing.fahrenheit,
      freezing.kelvin,
      freezing.inUnit(.rankine),
      boiling.fahrenheit,
      Temperature.fahrenheit(-40).celsius,
    ];

    // Assert
    expect(values[0], closeToRelative(expected: 32));
    expect(values[1], 273.15);
    expect(values[2], closeToRelative(expected: 491.67));
    expect(values[3], closeToRelative(expected: 212));
    expect(values[4], closeToRelative(expected: -40));
  });

  test('a reading round trips through every scale', () {
    // Arrange
    final readings = [
      for (var c = -273; c <= 1000; c += 17) Temperature.celsius(c),
    ];

    // Act
    final back = [
      for (final reading in readings)
        for (final unit in TemperatureUnit.values)
          reading.toUnit(unit).inUnit(.celsius),
    ];

    // Assert
    for (var index = 0; index < back.length; index++) {
      final reading = readings[index ~/ TemperatureUnit.values.length];
      expect(back[index], closeTo(reading.value, 1e-9));
    }
  });

  test('a reading in its own scale reads back exactly', () {
    // Arrange
    final reading = Temperature.fahrenheit(69.8);

    // Act
    final value = reading.inUnit(.fahrenheit);

    // Assert
    expect(value, 69.8);
    expect(reading.toString(), '69.8 °F');
  });

  test('the difference of two temperatures is a delta', () {
    // Arrange
    final inside = Temperature.celsius(21);

    // Act
    final delta = inside.difference(Temperature.celsius(18));

    // Assert
    expect(delta, isA<TemperatureDelta>());
    expect(delta.value, 3);
    expect(delta.unit, TemperatureUnit.celsius);
  });

  test('a difference across scales is in the scale of the left one', () {
    // Arrange
    final inside = Temperature.celsius(21);

    // Act
    final delta = inside.difference(Temperature.fahrenheit(50));

    // Assert
    expect(delta.value, closeToRelative(expected: 11));
  });

  test('a temperature plus and minus a delta is a temperature', () {
    // Arrange
    final inside = Temperature.celsius(21);

    // Act
    final warmer = inside + TemperatureDelta.celsius(2);
    final colder = inside - TemperatureDelta.fahrenheit(9);

    // Assert
    expect(warmer, Temperature.celsius(23));
    expect(colder.value, closeToRelative(expected: 16));
  });

  test('a delta of 1 °C is a delta of 1 K and of 1.8 °F', () {
    // Arrange
    final delta = TemperatureDelta.celsius(1);

    // Act
    final values = [delta.kelvins, delta.fahrenheit];

    // Assert
    expect(values[0], 1);
    expect(values[1], closeToRelative(expected: 1.8));
  });

  test('deltas add, scale and compare as linear measures', () {
    // Arrange
    final delta = TemperatureDelta.celsius(2);

    // Act
    final total = TemperatureDelta.sum([delta, delta * 2, -delta]);

    // Assert
    expect(total, TemperatureDelta.kelvins(4));
    expect(delta < TemperatureDelta.fahrenheit(4), isTrue);
  });

  test('absolute zero is the same in every scale', () {
    // Arrange
    final zeros = [
      Temperature.kelvin(0),
      Temperature.celsius(-273.15),
      Temperature.fahrenheit(-459.67),
      Temperature.of(value: 0, unit: .rankine),
    ];

    // Act
    final equal = zeros.every((zero) => zero == Temperature.absoluteZero);

    // Assert
    expect(equal, isTrue);
  });

  test('a temperature below absolute zero throws BelowAbsoluteZeroError', () {
    // Arrange
    final calls = [
      () => Temperature.celsius(-273.16),
      () => Temperature.kelvin(-1),
      () => Temperature.celsius(-270) - TemperatureDelta.kelvins(10),
      () => Temperature.parse('-500 °F'),
    ];

    // Act
    final results = calls;

    // Assert
    for (final call in results) {
      expect(call, throwsA(isA<BelowAbsoluteZeroError>()));
    }
  });

  test('tryParse is null below absolute zero', () {
    // Arrange
    const text = '-300 °C';

    // Act
    final temperature = Temperature.tryParse(text);

    // Assert
    expect(temperature, isNull);
  });

  test('equal temperatures in two scales are equal with one hash code', () {
    // Arrange
    final celsius = Temperature.celsius(0);
    final kelvin = Temperature.kelvin(273.15);

    // Act
    final equal = celsius == kelvin;

    // Assert
    expect(equal, isTrue);
    expect(celsius.hashCode, kelvin.hashCode);
    expect(celsius.compareTo(kelvin), 0);
  });

  test('temperatures order, min, max and clamp by their warmth', () {
    // Arrange
    final cold = Temperature.celsius(5);
    final warm = Temperature.fahrenheit(80);
    final mild = Temperature.celsius(15);

    // Act
    final sorted = [warm, mild, cold]..sort();

    // Assert
    expect(sorted, [cold, mild, warm]);
    expect(cold.min(warm), same(cold));
    expect(cold.max(warm), same(warm));
    expect(Temperature.celsius(40).clamp(lower: cold, upper: warm), same(warm));
    expect(cold < warm && warm > cold && cold <= cold && cold >= cold, isTrue);
    expect(
      cold.isCloseTo(
        other: Temperature.celsius(5.4),
        tolerance: TemperatureDelta.celsius(0.5),
      ),
      isTrue,
    );
  });

  test('roundTo rounds on the scale of the step', () {
    // Arrange
    final reading = Temperature.celsius(21.4);

    // Act
    final half = reading.roundTo(step: TemperatureDelta.celsius(0.5));
    final fahrenheit = reading.roundTo(step: TemperatureDelta.fahrenheit(1));

    // Assert
    expect(half, Temperature.celsius(21.5));
    expect(fahrenheit.unit, TemperatureUnit.fahrenheit);
    expect(fahrenheit.value, 71);
  });

  test('roundTo a step of zero throws an InvalidStepError', () {
    // Arrange
    final reading = Temperature.celsius(21.4);

    // Act
    Temperature round() => reading.roundTo(step: TemperatureDelta.celsius(0));

    // Assert
    expect(round, throwsA(isA<InvalidStepError>()));
  });

  test('parse reads every symbol of a scale', () {
    // Arrange
    const texts = [
      '21 °C',
      '21°C',
      '21 ℃',
      '21 degC',
      '21 Celsius',
      '294.15 K',
    ];

    // Act
    final temperatures = [for (final text in texts) Temperature.parse(text)];

    // Assert
    for (final temperature in temperatures) {
      expect(temperature.celsius, closeToRelative(expected: 21));
    }
  });

  test('a mass unit is not a temperature', () {
    // Arrange
    const text = '5 kg';

    // Act
    Temperature parse() => Temperature.parse(text);

    // Assert
    expect(parse, throwsA(isA<UnknownUnitError>()));
  });

  test('a conversion uses the exact ratio of the two degrees', () {
    // Arrange
    final readings = [
      Temperature.celsius(21),
      Temperature.celsius(37),
      Temperature.fahrenheit(-40),
      Temperature.fahrenheit(212),
    ];

    // Act
    final converted = [
      readings[0].fahrenheit,
      readings[1].fahrenheit,
      readings[2].celsius,
      readings[3].celsius,
    ];

    // Assert
    expect(converted, [69.8, 98.6, -40, 100]);
  });
}
