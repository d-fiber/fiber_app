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

import 'support/normalize.dart';
import 'support/samples.dart';

void main() {
  var language = 'fr';
  final samples = Samples(DateTime(2026, 11, 27, 14, 5));

  setUpAll(() => Format.set(() => language));

  setUp(() => language = 'fr');

  test('dates', () {
    // Arrange
    final helper = samples.dates;

    // Act
    final lines = helper().map(normalize);

    // Assert
    expect(lines, ['vendredi 27 novembre 2026', '27/11/2026', '14:05']);
  });

  test('relative times', () {
    // Arrange
    final helper = samples.relativeTimes;

    // Act
    final lines = helper().map(normalize);

    // Assert
    expect(lines, ['il y a 5 minutes', 'hier', 'dans 3 semaines']);
  });

  test('numbers', () {
    // Arrange
    final helper = samples.numbers;

    // Act
    final lines = helper().map(normalize);

    // Assert
    expect(lines, ['1 234,5', '25 %', '1,5 M']);
  });

  test('prices', () {
    // Arrange
    final helper = samples.prices;

    // Act
    final lines = helper().map(normalize);

    // Assert
    expect(lines, [
      '12,50 €',
      '0,30 €',
      '1 234,50 USD',
      '3,34 € + 3,33 € + 3,33 €',
    ]);
  });

  test('durations', () {
    // Arrange
    final helper = samples.durations;

    // Act
    final lines = helper().map(normalize);

    // Assert
    expect(lines, ['03:42', '1 heure et 5 minutes', '1 h et 5 min']);
  });

  test('units', () {
    // Arrange
    final helper = samples.units;

    // Act
    final lines = helper().map(normalize);

    // Assert
    expect(lines, ['1,5 Mo', '4,3 km', '2,6 mi', '21 °C', '330 ml', '52 m²']);
  });

  test('a change of language shows at the next call', () {
    // Arrange
    final french = samples.relativeTimes();

    // Act
    language = 'en';
    final english = samples.relativeTimes();

    // Assert
    expect(french[1], 'hier');
    expect(english, ['5 minutes ago', 'yesterday', 'in 3 weeks']);
  });
}
