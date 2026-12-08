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

void main() {
  test('a length per a duration is a speed', () {
    // Arrange
    final distance = Length.kilometers(90);

    // Act
    final speed = distance.per(const Duration(hours: 1));

    // Assert
    expect(speed, isA<Speed>());
    expect(speed.metersPerSecond, 25);
    expect(speed.kilometersPerHour, closeToRelative(expected: 90));
  });

  test('a length by a length is an area', () {
    // Arrange
    final width = Length.meters(4);

    // Act
    final area = width.by(Length.centimeters(250));

    // Assert
    expect(area, Area.squareMeters(10));
  });

  test('a length at a speed is a duration', () {
    // Arrange
    final distance = Length.kilometers(120);

    // Act
    final time = distance.at(Speed.kilometersPerHour(80));

    // Assert
    expect(time, const Duration(hours: 1, minutes: 30));
  });

  test('a speed over a duration is a length', () {
    // Arrange
    final speed = Speed.kilometersPerHour(90);

    // Act
    final distance = speed.over(const Duration(minutes: 5));

    // Assert
    expect(distance.meters, closeToRelative(expected: 7500));
  });

  test('a speed per a duration is an acceleration', () {
    // Arrange
    final speed = Speed.metersPerSecond(30);

    // Act
    final acceleration = speed.per(const Duration(seconds: 6));

    // Assert
    expect(acceleration, Acceleration.metersPerSecondSquared(5));
  });

  test('an acceleration over a duration is a speed', () {
    // Arrange
    final gravity = Acceleration.standardGravities(1);

    // Act
    final speed = gravity.over(const Duration(seconds: 2));

    // Assert
    expect(speed.metersPerSecond, closeToRelative(expected: 19.6133));
  });

  test('an area by a length is a volume', () {
    // Arrange
    final floor = Area.squareMeters(20);

    // Act
    final volume = floor.by(Length.centimeters(5));

    // Assert
    expect(volume.liters, closeToRelative(expected: 1000));
  });

  test('a power over a duration is an energy', () {
    // Arrange
    final heater = Power.kilowatts(2);

    // Act
    final energy = heater.over(const Duration(minutes: 90));

    // Assert
    expect(energy.kilowattHours, closeToRelative(expected: 3));
  });

  test('an energy per a duration is a power', () {
    // Arrange
    final energy = Energy.kilowattHours(3);

    // Act
    final power = energy.per(const Duration(hours: 2));

    // Assert
    expect(power.kilowatts, closeToRelative(expected: 1.5));
  });

  test('an energy at a power is a duration', () {
    // Arrange
    final battery = Energy.kilowattHours(11);

    // Act
    final time = battery.at(Power.kilowatts(11));

    // Assert
    expect(time, const Duration(hours: 1));
  });

  test('microseconds of a duration count in a derived measure', () {
    // Arrange
    final distance = Length.meters(1);

    // Act
    final speed = distance.per(const Duration(microseconds: 500000));

    // Assert
    expect(speed.metersPerSecond, 2);
  });

  test('dividing by a zero duration, speed or power throws', () {
    // Arrange
    final calls = [
      () => Length.meters(1).per(Duration.zero),
      () => Length.meters(1).at(Speed.zero),
      () => Speed.metersPerSecond(1).per(Duration.zero),
      () => Energy.joules(1).per(Duration.zero),
      () => Energy.joules(1).at(Power.zero),
    ];

    // Act
    final results = calls;

    // Assert
    for (final call in results) {
      expect(call, throwsA(isA<MeasureDivisionByZeroError>()));
    }
  });

  test('a duration too long for a Duration throws DurationOverflowError', () {
    // Arrange
    final distance = Length.meters(1e300);

    // Act
    Duration time() => distance.at(Speed.metersPerSecond(1));

    // Assert
    expect(time, throwsA(isA<DurationOverflowError>()));
  });

  test('a negative duration gives a negative derived measure', () {
    // Arrange
    final speed = Speed.metersPerSecond(10);

    // Act
    final distance = speed.over(const Duration(seconds: -3));

    // Assert
    expect(distance, Length.meters(-30));
  });
}
