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

import 'package:clock/clock.dart';
import 'package:fiber_app/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('startOfDay and endOfDay', () {
    test('keep the day and the zone of the date', () {
      // Arrange
      final local = DateTime(2026, 3, 29, 15, 30);
      final utc = DateTime.utc(2026, 3, 29, 15, 30);

      // Act
      final starts = [local.startOfDay, utc.startOfDay];
      final ends = [local.endOfDay, utc.endOfDay];

      // Assert
      expect(starts, [DateTime(2026, 3, 29), DateTime.utc(2026, 3, 29)]);
      expect(starts.map((date) => date.isUtc), [false, true]);
      expect(ends.first, DateTime(2026, 3, 29, 23, 59, 59, 999, 999));
      expect(ends.last.isUtc, isTrue);
    });
  });

  group('isSameDay', () {
    test('compares the calendar day', () {
      // Arrange
      final morning = DateTime(2026, 5, 4, 8);

      // Act
      final isSame = morning.isSameDay(DateTime(2026, 5, 4, 23, 59));
      final isNext = morning.isSameDay(DateTime(2026, 5, 5));

      // Assert
      expect(isSame, isTrue);
      expect(isNext, isFalse);
    });

    test('sees the other date in the zone of this one', () {
      // Arrange
      final utc = DateTime.utc(2026, 5, 4, 12);
      final local = utc.toLocal();

      // Act
      final isSame = utc.isSameDay(local);

      // Assert
      expect(isSame, isTrue);
    });
  });

  group('isToday and isYesterday', () {
    test('follow the clock', () {
      // Arrange
      final now = DateTime(2026, 5, 4, 0, 30);

      // Act
      final days = withClock(
        Clock.fixed(now),
        () => [
          DateTime(2026, 5, 4, 23).isToday,
          DateTime(2026, 5, 3, 23).isToday,
          DateTime(2026, 5, 3, 1).isYesterday,
          DateTime(2026, 5, 2).isYesterday,
        ],
      );

      // Assert
      expect(days, [true, false, true, false]);
    });

    test('isYesterday crosses a year and a leap day', () {
      // Act
      final days = [
        withClock(Clock.fixed(DateTime(2027, 1, 1, 9)), () => DateTime(2026, 12, 31).isYesterday),
        withClock(Clock.fixed(DateTime(2028, 3, 1, 9)), () => DateTime(2028, 2, 29).isYesterday),
      ];

      // Assert
      expect(days, [true, true]);
    });
  });

  group('startOfWeek', () {
    test('starts on Monday by default', () {
      // Arrange
      final sunday = DateTime(2026, 5, 10, 18);

      // Act
      final start = sunday.startOfWeek();

      // Assert
      expect(start, DateTime(2026, 5, 4));
    });

    test('starts on the day asked, the date itself when it is that day', () {
      // Arrange
      final wednesday = DateTime(2026, 5, 6, 18);

      // Act
      final starts = [
        for (var day = DateTime.monday; day <= DateTime.sunday; day++) wednesday.startOfWeek(firstDay: day).day,
      ];

      // Assert
      expect(starts, [4, 5, 6, 30, 1, 2, 3]);
    });

    test('keeps a UTC date in UTC', () {
      // Act
      final start = DateTime.utc(2026, 5, 6).startOfWeek();

      // Assert
      expect(start, DateTime.utc(2026, 5, 4));
    });

    test('throws an InvalidWeekdayError outside 1 to 7', () {
      // Act
      DateTime before() => DateTime(2026).startOfWeek(firstDay: 0);
      DateTime after() => DateTime(2026).startOfWeek(firstDay: 8);

      // Assert
      expect(before, throwsA(isA<InvalidWeekdayError>()));
      expect(after, throwsA(isA<InvalidWeekdayError>()));
    });
  });

  group('daysUntil', () {
    test('counts calendar days, whatever the length of the days', () {
      // Act
      final counts = [
        DateTime(2026, 3, 29).daysUntil(DateTime(2026, 3, 30)),
        DateTime(2026, 10, 25, 23).daysUntil(DateTime(2026, 10, 26, 1)),
        DateTime(2026, 12, 31).daysUntil(DateTime(2027, 1, 2)),
        DateTime(2026, 5, 4).daysUntil(DateTime(2026, 5, 1, 23)),
        DateTime(2026, 5, 4, 23).daysUntil(DateTime(2026, 5, 4)),
      ];

      // Assert
      expect(counts, [1, 1, 2, -3, 0]);
    });
  });
}
