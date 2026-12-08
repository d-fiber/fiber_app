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

import '../support/relative.dart';

final class _Reference {
  final ScaledUnit unit;
  final String baseUnits;
  final String source;

  const _Reference({
    required this.unit,
    required this.baseUnits,
    required this.source,
  });
}

const List<_Reference> _exact = [
  _Reference(
    unit: LengthUnit.inch,
    baseUnits: '0.0254',
    source: 'yard and pound agreement, 1959',
  ),
  _Reference(
    unit: LengthUnit.foot,
    baseUnits: '0.3048',
    source: 'yard and pound agreement, 1959',
  ),
  _Reference(
    unit: LengthUnit.yard,
    baseUnits: '0.9144',
    source: 'yard and pound agreement, 1959',
  ),
  _Reference(
    unit: LengthUnit.mile,
    baseUnits: '1609.344',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: LengthUnit.nauticalMile,
    baseUnits: '1852',
    source: 'SI Brochure',
  ),
  _Reference(
    unit: MassUnit.pound,
    baseUnits: '0.45359237',
    source: 'yard and pound agreement, 1959',
  ),
  _Reference(
    unit: MassUnit.ounce,
    baseUnits: '0.028349523125',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: MassUnit.stone,
    baseUnits: '6.35029318',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: MassUnit.shortTon,
    baseUnits: '907.18474',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: MassUnit.longTon,
    baseUnits: '1016.0469088',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: VolumeUnit.cubicMeter,
    baseUnits: '1000',
    source: 'SI Brochure',
  ),
  _Reference(
    unit: VolumeUnit.gallonUs,
    baseUnits: '3.785411784',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: VolumeUnit.gallonImperial,
    baseUnits: '4.54609',
    source: 'UK Act 1985',
  ),
  _Reference(
    unit: VolumeUnit.cubicInch,
    baseUnits: '0.016387064',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: VolumeUnit.cubicFoot,
    baseUnits: '28.316846592',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: AreaUnit.acre,
    baseUnits: '4046.8564224',
    source: 'NIST Handbook 44',
  ),
  _Reference(unit: AreaUnit.hectare, baseUnits: '10000', source: 'SI Brochure'),
  _Reference(
    unit: AreaUnit.squareMile,
    baseUnits: '2589988.110336',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: AccelerationUnit.standardGravity,
    baseUnits: '9.80665',
    source: '3rd CGPM, 1901',
  ),
  _Reference(
    unit: PressureUnit.bar,
    baseUnits: '100000',
    source: 'SI Brochure',
  ),
  _Reference(
    unit: PressureUnit.atmosphere,
    baseUnits: '101325',
    source: 'SI Brochure',
  ),
  _Reference(
    unit: PressureUnit.millimeterOfMercury,
    baseUnits: '133.322387415',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: EnergyUnit.calorie,
    baseUnits: '4.184',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: EnergyUnit.kilowattHour,
    baseUnits: '3600000',
    source: 'SI Brochure',
  ),
  _Reference(
    unit: EnergyUnit.britishThermalUnit,
    baseUnits: '1055.05585262',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: PowerUnit.metricHorsepower,
    baseUnits: '735.49875',
    source: 'NIST SP 811',
  ),
];

const List<_Reference> _derived = [
  _Reference(
    unit: SpeedUnit.kilometerPerHour,
    baseUnits: '0.277777777777777778',
    source: 'km/h',
  ),
  _Reference(
    unit: SpeedUnit.milePerHour,
    baseUnits: '0.44704',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: SpeedUnit.knot,
    baseUnits: '0.514444444444444444',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: PressureUnit.poundPerSquareInch,
    baseUnits: '6894.757293168361',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: PressureUnit.inchOfMercury,
    baseUnits: '3386.388640341',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: PowerUnit.horsepower,
    baseUnits: '745.69987158227022',
    source: 'NIST SP 811',
  ),
  _Reference(
    unit: VolumeUnit.fluidOunceUs,
    baseUnits: '0.0295735295625',
    source: 'NIST Handbook 44',
  ),
  _Reference(
    unit: AngleUnit.degree,
    baseUnits: '0.017453292519943295',
    source: 'pi / 180',
  ),
];

final class _Equivalence {
  final String description;
  final double left;
  final double right;

  const _Equivalence({
    required this.description,
    required this.left,
    required this.right,
  });
}

void main() {
  for (final reference in _exact) {
    test('${reference.unit.symbol} is exactly ${reference.baseUnits} base '
        'units (${reference.source})', () {
      // Arrange
      final expected = double.parse(reference.baseUnits);

      // Act
      final factor = reference.unit.factor;

      // Assert
      expect(factor, expected);
    });
  }

  for (final reference in _derived) {
    test('${reference.unit.symbol} is ${reference.baseUnits} base units '
        '(${reference.source})', () {
      // Arrange
      final expected = double.parse(reference.baseUnits);

      // Act
      final factor = reference.unit.factor;

      // Assert
      expect(factor, closeToRelative(expected: expected, tolerance: 1e-15));
    });
  }

  final equivalences = [
    _Equivalence(
      description: 'a mile is 5280 feet',
      left: Length.miles(1).feet,
      right: 5280,
    ),
    _Equivalence(
      description: 'a yard is 36 inches',
      left: Length.of(value: 1, unit: .yard).inches,
      right: 36,
    ),
    _Equivalence(
      description: 'a pound is 16 ounces',
      left: Mass.pounds(1).ounces,
      right: 16,
    ),
    _Equivalence(
      description: 'a stone is 14 pounds',
      left: Mass.of(value: 1, unit: .stone).pounds,
      right: 14,
    ),
    _Equivalence(
      description: 'a short ton is 2000 pounds',
      left: Mass.of(value: 1, unit: .shortTon).pounds,
      right: 2000,
    ),
    _Equivalence(
      description: 'a long ton is 2240 pounds',
      left: Mass.of(value: 1, unit: .longTon).pounds,
      right: 2240,
    ),
    _Equivalence(
      description: 'an acre is 43560 square feet',
      left: Area.acres(1).squareFeet,
      right: 43560,
    ),
    _Equivalence(
      description: 'a square mile is 640 acres',
      left: Area.of(value: 1, unit: .squareMile).acres,
      right: 640,
    ),
    _Equivalence(
      description: 'a US gallon is 231 cubic inches',
      left: Volume.of(value: 1, unit: .gallonUs).inUnit(.cubicInch),
      right: 231,
    ),
    _Equivalence(
      description: 'a US gallon is 128 US fluid ounces',
      left: Volume.of(value: 1, unit: .gallonUs).inUnit(.fluidOunceUs),
      right: 128,
    ),
    _Equivalence(
      description: 'an imperial gallon is 160 imperial fluid ounces',
      left: Volume.of(
        value: 1,
        unit: .gallonImperial,
      ).inUnit(.fluidOunceImperial),
      right: 160,
    ),
    _Equivalence(
      description: 'an imperial pint is 20 imperial fluid ounces',
      left: Volume.of(
        value: 1,
        unit: .pintImperial,
      ).inUnit(.fluidOunceImperial),
      right: 20,
    ),
    _Equivalence(
      description: 'a US cup is 16 US tablespoons',
      left: Volume.of(value: 1, unit: .cupUs).inUnit(.tablespoonUs),
      right: 16,
    ),
    _Equivalence(
      description: 'a US tablespoon is 3 US teaspoons',
      left: Volume.of(value: 1, unit: .tablespoonUs).inUnit(.teaspoonUs),
      right: 3,
    ),
    _Equivalence(
      description: 'a knot is 1.852 km/h',
      left: Speed.knots(1).kilometersPerHour,
      right: 1.852,
    ),
    _Equivalence(
      description: '90 km/h is 25 m/s',
      left: Speed.kilometersPerHour(90).metersPerSecond,
      right: 25,
    ),
    _Equivalence(
      description: '60 mph is 96.56064 km/h',
      left: Speed.milesPerHour(60).kilometersPerHour,
      right: 96.56064,
    ),
    _Equivalence(
      description: 'an atmosphere is 1013.25 hPa',
      left: Pressure.atmospheres(1).hectopascals,
      right: 1013.25,
    ),
    _Equivalence(
      description: 'a bar is 1000 mbar',
      left: Pressure.bars(1).inUnit(.millibar),
      right: 1000,
    ),
    _Equivalence(
      description: 'a kWh is 3.6 MJ',
      left: Energy.kilowattHours(1).inUnit(.megajoule),
      right: 3.6,
    ),
    _Equivalence(
      description: 'a kcal is 4.184 kJ',
      left: Energy.kilocalories(1).kilojoules,
      right: 4.184,
    ),
    _Equivalence(
      description: 'a turn is 360 degrees',
      left: Angle.turns(1).degrees,
      right: 360,
    ),
    _Equivalence(
      description: 'a degree is 60 arcminutes',
      left: Angle.degrees(1).inUnit(.arcminute),
      right: 60,
    ),
    _Equivalence(
      description: 'a turn is 400 gradians',
      left: Angle.turns(1).inUnit(.gradian),
      right: 400,
    ),
    _Equivalence(
      description: 'a delta of 10 °C is 18 °F',
      left: TemperatureDelta.celsius(10).fahrenheit,
      right: 18,
    ),
  ];

  for (final equivalence in equivalences) {
    test(equivalence.description, () {
      // Arrange
      final expected = equivalence.right;

      // Act
      final actual = equivalence.left;

      // Assert
      expect(actual, closeToRelative(expected: expected, tolerance: 1e-14));
    });
  }
}
