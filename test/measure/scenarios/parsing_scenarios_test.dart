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

final class _Case {
  final String text;
  final double value;
  final LengthUnit unit;

  const _Case({required this.text, required this.value, required this.unit});
}

const List<_Case> _lengths = [
  _Case(text: '12.5 km', value: 12.5, unit: .kilometer),
  _Case(text: '12.5km', value: 12.5, unit: .kilometer),
  _Case(text: '  12.5   km  ', value: 12.5, unit: .kilometer),
  _Case(text: '12.5 km', value: 12.5, unit: .kilometer),
  _Case(text: '12.5 km', value: 12.5, unit: .kilometer),
  _Case(text: '12.5 KM', value: 12.5, unit: .kilometer),
  _Case(text: '12.5 kilometres', value: 12.5, unit: .kilometer),
  _Case(text: '-3 m', value: -3, unit: .meter),
  _Case(text: '+3 m', value: 3, unit: .meter),
  _Case(text: '.5 m', value: 0.5, unit: .meter),
  _Case(text: '3. m', value: 3, unit: .meter),
  _Case(text: '1.5e3 m', value: 1500, unit: .meter),
  _Case(text: '1E-3 m', value: 0.001, unit: .meter),
  _Case(text: '5 µm', value: 5, unit: .micrometer),
  _Case(text: '5 μm', value: 5, unit: .micrometer),
  _Case(text: '5 nm', value: 5, unit: .nanometer),
  _Case(text: '5 NM', value: 5, unit: .nauticalMile),
  _Case(text: '5 Mi', value: 5, unit: .mile),
  _Case(text: '11"', value: 11, unit: .inch),
  _Case(text: '11″', value: 11, unit: .inch),
  _Case(text: "6'", value: 6, unit: .foot),
  _Case(text: "5'11\"", value: 71, unit: .inch),
  _Case(text: '5′ 11″', value: 71, unit: .inch),
  _Case(text: "5' 11''", value: 71, unit: .inch),
  _Case(text: "-5'11\"", value: -71, unit: .inch),
  _Case(text: "5.5'0.5\"", value: 66.5, unit: .inch),
];

const List<String> _malformed = [
  '',
  '   ',
  'km',
  '12.5',
  '12,5 km',
  '1,000 m',
  '1 000 m',
  '12..5 km',
  '- 3 m',
  '--3 m',
  '٣ m',
];

void main() {
  for (final example in _lengths) {
    test('parse reads "${example.text}"', () {
      // Arrange
      final text = example.text;

      // Act
      final length = Length.parse(text);

      // Assert
      expect(length.value, example.value);
      expect(length.unit, example.unit);
      expect(Length.tryParse(text), length);
    });
  }

  for (final text in _malformed) {
    test('parse refuses "$text" as malformed', () {
      // Arrange
      final input = text;

      // Act
      Length parse() => Length.parse(input);

      // Assert
      expect(
        parse,
        throwsA(
          isA<MalformedMeasureError>().having((e) => e.text, 'text', text),
        ),
      );
      expect(Length.tryParse(input), isNull);
    });
  }

  test('an unknown unit throws an UnknownUnitError naming it', () {
    // Arrange
    const text = '12 parsecs';

    // Act
    Length parse() => Length.parse(text);

    // Assert
    expect(
      parse,
      throwsA(
        isA<UnknownUnitError>()
            .having((e) => e.text, 'text', text)
            .having((e) => e.unitText, 'unitText', 'parsecs'),
      ),
    );
    expect(Length.tryParse(text), isNull);
  });

  test('a unit of another quantity is unknown', () {
    // Arrange
    const texts = ['5 kg', '5 m²', '5 km/h', '5 °C', '5 km extra', '0x10 m'];

    // Act
    final lengths = [for (final text in texts) Length.tryParse(text)];

    // Assert
    expect(lengths, everyElement(isNull));
    expect(() => Length.parse('5 kg'), throwsA(isA<UnknownUnitError>()));
  });

  test('a number past the largest double throws NonFiniteMeasureError', () {
    // Arrange
    const text = '1e400 m';

    // Act
    Length parse() => Length.parse(text);

    // Assert
    expect(parse, throwsA(isA<NonFiniteMeasureError>()));
    expect(Length.tryParse(text), isNull);
  });

  test('a number below the smallest double reads as zero', () {
    // Arrange
    const text = '1e-400 m';

    // Act
    final length = Length.parse(text);

    // Assert
    expect(length, Length.zero);
  });

  test('a symbol that differs only by case from another stays exact', () {
    // Arrange
    const texts = ['3 MPa', '3 mbar', '3 Mbar', '3 kcal', '3 Cal', '3 cal'];

    // Act
    final pressures = [Pressure.parse(texts[0]), Pressure.parse(texts[1])];
    final energies = [for (final text in texts.sublist(3)) Energy.parse(text)];

    // Assert
    expect(pressures.map((p) => p.unit), [
      PressureUnit.megapascal,
      PressureUnit.millibar,
    ]);
    expect(Pressure.parse(texts[2]).unit, PressureUnit.millibar);
    expect(energies.map((e) => e.unit), [
      EnergyUnit.kilocalorie,
      EnergyUnit.kilocalorie,
      EnergyUnit.calorie,
    ]);
  });

  test('each quantity parses its own units', () {
    // Arrange
    final parsed = [
      Mass.parse('2.5 kg'),
      Mass.parse('12 lbs'),
      Volume.parse('1.5 L'),
      Volume.parse('2 US gal'),
      Volume.parse('2 imp gal'),
      Area.parse('120 m²'),
      Area.parse('120 m2'),
      Speed.parse('90 km/h'),
      Acceleration.parse('9.81 m/s²'),
      Pressure.parse('2.2 bar'),
      Energy.parse('12 kWh'),
      Power.parse('7.4 kW'),
      Angle.parse('45°'),
      TemperatureDelta.parse('5 °C'),
    ];

    // Act
    final texts = [for (final measure in parsed) '$measure'];

    // Assert
    expect(texts, [
      '2.5 kg',
      '12 lb',
      '1.5 L',
      '2 gal',
      '2 imp gal',
      '120 m²',
      '120 m²',
      '90 km/h',
      '9.81 m/s²',
      '2.2 bar',
      '12 kWh',
      '7.4 kW',
      '45 °',
      '5 °C',
    ]);
  });

  test('tryParse of each quantity is null for a bad text', () {
    // Arrange
    const text = '12 parsecs';

    // Act
    final results = [
      Mass.tryParse(text),
      Volume.tryParse(text),
      Area.tryParse(text),
      Speed.tryParse(text),
      Acceleration.tryParse(text),
      Pressure.tryParse(text),
      Energy.tryParse(text),
      Power.tryParse(text),
      Angle.tryParse(text),
      TemperatureDelta.tryParse(text),
      Temperature.tryParse(text),
    ];

    // Assert
    expect(results, everyElement(isNull));
  });

  test('toString of a measure parses back to the same measure', () {
    // Arrange
    final measures = [
      Length.of(value: 1.75, unit: .kilometer),
      Length.of(value: -0.3048, unit: .meter),
      Length.of(value: 3, unit: .foot),
    ];

    // Act
    final parsed = [for (final measure in measures) Length.parse('$measure')];

    // Assert
    expect(parsed, measures);
  });
}
