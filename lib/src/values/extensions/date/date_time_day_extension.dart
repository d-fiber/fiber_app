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
import 'package:fiber_app/src/values/extensions/errors/extension_error.dart';

/// The calendar day of a date, in the zone of the date: a UTC date stays
/// in UTC, a local one stays local.
///
/// Days are counted on the calendar, so a day of 23 or 25 hours, when the
/// clocks change, is still one day.
///
/// ```dart
/// final dueToday = tasks.where((task) => task.due.isToday);
/// final late = today.daysUntil(task.due) < 0;
/// ```
extension DateTimeDayExtension on DateTime {
  /// The first instant of the day of this date, at midnight.
  DateTime get startOfDay => isUtc ? DateTime.utc(year, month, day) : DateTime(year, month, day);

  /// The last instant of the day of this date: `23:59:59.999999`, or
  /// `23:59:59.999` on the web.
  ///
  /// To check that a date falls on a day, compare it with the [startOfDay]
  /// of this day and of the next one rather than with this instant.
  DateTime get endOfDay =>
      isUtc ? DateTime.utc(year, month, day, 23, 59, 59, 999, 999) : DateTime(year, month, day, 23, 59, 59, 999, 999);

  /// Whether [other] falls on the same day as this date, [other] being
  /// first seen in the zone of this date.
  bool isSameDay(DateTime other) {
    final seen = _inZone(other);
    return seen.year == year && seen.month == month && seen.day == day;
  }

  /// Whether this date falls today.
  bool get isToday => isSameDay(clock.now());

  /// Whether this date falls on the day before today.
  bool get isYesterday {
    final now = _inZone(clock.now());
    final yesterday = DateTime.utc(now.year, now.month, now.day - 1);
    return yesterday.year == year && yesterday.month == month && yesterday.day == day;
  }

  /// The first instant of the week of this date, the week starting on
  /// [firstDay], from `DateTime.monday` (the default) to `DateTime.sunday`.
  ///
  /// Throws an [InvalidWeekdayError] when [firstDay] is not between 1 and 7.
  ///
  /// ```dart
  /// final week = today.startOfWeek();
  /// final usWeek = today.startOfWeek(firstDay: DateTime.sunday);
  /// ```
  DateTime startOfWeek({int firstDay = DateTime.monday}) {
    if (firstDay < DateTime.monday || firstDay > DateTime.sunday) throw InvalidWeekdayError(firstDay);
    final back = (weekday - firstDay) % DateTime.daysPerWeek;
    return isUtc ? DateTime.utc(year, month, day - back) : DateTime(year, month, day - back);
  }

  /// The count of calendar days from this date to [other], negative when
  /// [other] comes first, [other] being first seen in the zone of this
  /// date.
  ///
  /// ```dart
  /// today.daysUntil(birthday); // 3
  /// ```
  int daysUntil(DateTime other) {
    final seen = _inZone(other);
    return DateTime.utc(seen.year, seen.month, seen.day).difference(DateTime.utc(year, month, day)).inDays;
  }

  DateTime _inZone(DateTime other) => isUtc ? other.toUtc() : other.toLocal();
}
