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

const int _calls = 100000;

const Duration _budget = Duration(seconds: 3);

Duration _timeOf(void Function(int index) call) {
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
  setUpAll(() => Format.set(() => 'fr_FR'));

  final moment = DateTime(2026, 11, 27, 14, 5);
  final now = DateTime(2026, 11, 28, 9);
  const money = Money.minor(minorUnits: 123456, currency: .eur);

  final calls = <String, void Function(int index)>{
    'date.short': (index) => Format.date.short(moment),
    'date.format': (index) => Format.date.format(
      moment: moment,
      date: .yearAbbrMonthDay,
      time: .hourMinute,
    ),
    'relative.from': (index) => Format.relative.from(time: moment, now: now),
    'relative.format': (index) =>
        Format.relative.format(value: -index % 50, unit: .day),
    'number.decimal': (index) => Format.number.decimal(value: index * 1.5),
    'number.parse': (index) => Format.number.parse('1 234,5'),
    'currency.price': (index) => Format.currency.price(amount: index * 0.5),
    'currency.format': (index) => Format.currency.format(money: money),
    'duration.long': (index) =>
        Format.duration.long(duration: Duration(seconds: index)),
    'unit.fileSize': (index) =>
        Format.unit.fileSize(size: DataSize.bytes(index * 1000)),
    'unit.distance': (index) =>
        Format.unit.distance(length: Length.meters(index), system: .metric),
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
}
