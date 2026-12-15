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

import 'dart:math' as math;

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter_test/flutter_test.dart';

Matcher _near(double expected) => closeTo(expected, expected.abs() * 1e-9 + 1e-12);

void main() {
  group('Pressure', () {
    test('reads each named unit by its definition', () {
      // Act
      final pascals = Pressure.pascals(101325);
      final hectopascals = Pressure.hectopascals(1013.25);
      final kilopascals = Pressure.kilopascals(100);
      final psi = Pressure.poundsPerSquareInch(1);

      // Assert
      expect(pascals.atmospheres, _near(1));
      expect(hectopascals.pascals, _near(101325));
      expect(kilopascals.bars, _near(1));
      expect(Pressure.bars(1).kilopascals, _near(100));
      expect(Pressure.atmospheres(1).hectopascals, _near(1013.25));
      expect(psi.pascals, _near(6894.757293168361));
      expect(Pressure.pascals(6894.757293168361).poundsPerSquareInch, _near(1));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Pressure.sum([Pressure.bars(1), Pressure.kilopascals(50)]);
      final none = Pressure.sum(const []);

      // Assert
      expect(sum.unit, PressureUnit.bar);
      expect(sum.bars, _near(1.5));
      expect(none, Pressure.zero);
    });
  });

  group('Mass', () {
    test('reads each named unit by its definition', () {
      // Act
      final milligrams = Mass.milligrams(1500);
      final ounces = Mass.ounces(16);

      // Assert
      expect(milligrams.grams, _near(1.5));
      expect(ounces.pounds, _near(1));
      expect(Mass.pounds(1).kilograms, _near(0.45359237));
      expect(Mass.kilograms(2).milligrams, _near(2000000));
      expect(Mass.kilograms(2500).tonnes, _near(2.5));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Mass.sum([Mass.kilograms(1), Mass.grams(250)]);
      final none = Mass.sum(const []);

      // Assert
      expect(sum.kilograms, _near(1.25));
      expect(none, Mass.zero);
    });
  });

  group('Length', () {
    test('reads each named unit by its definition', () {
      // Act
      final millimeters = Length.millimeters(25.4);
      final inches = Length.inches(12);

      // Assert
      expect(millimeters.inches, _near(1));
      expect(inches.feet, _near(1));
      expect(Length.miles(1).kilometers, _near(1.609344));
      expect(Length.meters(1.5).centimeters, _near(150));
      expect(Length.meters(1.5).millimeters, _near(1500));
      expect(Length.kilometers(1.609344).miles, _near(1));
    });
  });

  group('Area', () {
    test('reads each named unit by its definition', () {
      // Act
      final squareFeet = Area.squareFeet(43560);

      // Assert
      expect(squareFeet.acres, _near(1));
      expect(Area.hectares(1).squareMeters, _near(10000));
      expect(Area.squareKilometers(1).hectares, _near(100));
      expect(Area.hectares(250).squareKilometers, _near(2.5));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Area.sum([Area.hectares(1), Area.squareMeters(5000)]);
      final none = Area.sum(const []);

      // Assert
      expect(sum.hectares, _near(1.5));
      expect(none, Area.zero);
    });
  });

  group('Angle', () {
    test('reads each named unit by its definition', () {
      // Act
      final radians = Angle.radians(math.pi);

      // Assert
      expect(radians.degrees, _near(180));
      expect(radians.turns, _near(0.5));
      expect(Angle.turns(1).radians, _near(2 * math.pi));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Angle.sum([Angle.degrees(90), Angle.turns(0.25)]);
      final none = Angle.sum(const []);

      // Assert
      expect(sum.degrees, _near(180));
      expect(none, Angle.zero);
    });
  });

  group('Energy', () {
    test('reads each named unit by its definition', () {
      // Act
      final kilojoules = Energy.kilojoules(4.184);

      // Assert
      expect(kilojoules.kilocalories, _near(1));
      expect(kilojoules.joules, _near(4184));
      expect(Energy.kilowattHours(1).kilojoules, _near(3600));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Energy.sum([Energy.joules(500), Energy.kilojoules(1)]);
      final none = Energy.sum(const []);

      // Assert
      expect(sum.joules, _near(1500));
      expect(none, Energy.zero);
    });
  });

  group('Power', () {
    test('reads each named unit by its definition, the mechanical horsepower', () {
      // Act
      final horsepower = Power.horsepower(1);

      // Assert
      expect(horsepower.watts, _near(745.69987158227022));
      expect(Power.kilowatts(745.69987158227022 / 1000).horsepower, _near(1));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Power.sum([Power.kilowatts(1), Power.watts(500)]);
      final none = Power.sum(const []);

      // Assert
      expect(sum.kilowatts, _near(1.5));
      expect(none, Power.zero);
    });
  });

  group('Speed', () {
    test('reads each named unit by its definition', () {
      // Act
      final kilometersPerHour = Speed.kilometersPerHour(1.852);

      // Assert
      expect(kilometersPerHour.knots, _near(1));
      expect(Speed.kilometersPerHour(1.609344).milesPerHour, _near(1));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Speed.sum([Speed.metersPerSecond(1), Speed.kilometersPerHour(3.6)]);
      final none = Speed.sum(const []);

      // Assert
      expect(sum.metersPerSecond, _near(2));
      expect(none, Speed.zero);
    });
  });

  group('Volume', () {
    test('reads each named unit by its definition', () {
      // Act
      final liters = Volume.liters(1500);

      // Assert
      expect(liters.cubicMeters, _near(1.5));
      expect(Volume.liters(0.25).milliliters, _near(250));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Volume.sum([Volume.liters(1), Volume.milliliters(500)]);
      final none = Volume.sum(const []);

      // Assert
      expect(sum.liters, _near(1.5));
      expect(none, Volume.zero);
    });
  });

  group('Acceleration', () {
    test('reads each named unit by its definition', () {
      // Act
      final gravities = Acceleration.standardGravities(2);

      // Assert
      expect(gravities.metersPerSecondSquared, _near(19.6133));
      expect(Acceleration.metersPerSecondSquared(9.80665).standardGravities, _near(1));
    });

    test('sums in the unit of the first, and an empty sum is zero', () {
      // Act
      final sum = Acceleration.sum([Acceleration.standardGravities(1), Acceleration.metersPerSecondSquared(9.80665)]);
      final none = Acceleration.sum(const []);

      // Assert
      expect(sum.standardGravities, _near(2));
      expect(none, Acceleration.zero);
    });
  });

  group('TemperatureDelta', () {
    test('reads a difference in degrees Celsius as one in kelvins', () {
      // Act
      final delta = TemperatureDelta.fahrenheit(9);

      // Assert
      expect(delta.celsius, _near(5));
      expect(delta.kelvins, _near(5));
    });
  });
}
