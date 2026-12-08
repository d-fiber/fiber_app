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

const int _calls = 1000000;

const Duration _budget = Duration(seconds: 3);

typedef _Call = Object Function(int index);

Duration _timeOf(_Call call) {
  for (var index = 0; index < 1000; index++) {
    call(index);
  }
  final stopwatch = Stopwatch()..start();
  for (var index = 0; index < _calls; index++) {
    call(index);
  }
  return stopwatch.elapsed;
}

void main() {
  final kilometers = Length.kilometers(1.5);
  final readings = Temperature.celsius(21);
  final weight = Mass.kilograms(12.5);
  final calls = <String, _Call>{
    'inUnit': (index) => kilometers.inUnit(.mile),
    'toUnit': (index) => kilometers.toUnit(.foot),
    'of': (index) => Length.of(value: index, unit: .foot),
    'addition across units': (index) => kilometers + Length.meters(index),
    'comparison': (index) => kilometers < Length.meters(index),
    'temperature inUnit': (index) => readings.inUnit(.fahrenheit),
    'derived per': (index) => kilometers.per(const Duration(minutes: 3)),
    'data size addition': (index) => DataSize.bytes(index) + DataSize.zero,
    'mass times a factor': (index) => weight * 1.2,
  };

  for (final MapEntry(key: name, value: call) in calls.entries) {
    test('$_calls calls of $name stay within the budget', () {
      // Arrange
      final measured = call;

      // Act
      final elapsed = _timeOf(measured);

      // Assert
      expect(elapsed, lessThan(_budget));
    });
  }

  final slowCalls = <String, _Call>{
    'roundTo': (index) => weight.roundTo(step: Mass.kilograms(0.5)),
    'parse': (index) => Length.parse('12.5 km'),
    'split': (index) => weight.split(parts: 3, step: Mass.grams(1)),
  };

  for (final MapEntry(key: name, value: call) in slowCalls.entries) {
    test('$_calls calls of $name stay within a wider budget', () {
      // Arrange
      final measured = call;

      // Act
      final elapsed = _timeOf(measured);

      // Assert
      expect(elapsed, lessThan(const Duration(seconds: 20)));
    });
  }
}
