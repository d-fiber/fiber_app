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

import 'package:fiber_app/src/values/format/format_style.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:fiber_app/src/values/format/time/relative_numeric.dart';
import 'package:fiber_app/src/values/format/time/time_unit.dart';
import 'package:meta/meta.dart';

/// How far a moment is from now, in words: `il y a 5 minutes`, `in 2 days`,
/// `vorgestern`.
///
/// Use it, through `Format.relative`, for the time of a message, a post or
/// a last sync. [from] takes a moment and picks the unit itself; [format]
/// writes a count of a unit you chose. Each language gets its own plural
/// forms, so Polish writes `5 dni temu`.
///
/// ```dart
/// Format.relative.from(time: message.sentAt);             // il y a 5 minutes
/// Format.relative.format(value: -1, unit: .day);                 // il y a 1 jour
/// Format.relative.format(value: -1, unit: .day, numeric: .auto); // hier
/// Format.relative.format(value: 3, unit: .week, style: .short);  // dans 3 sem.
/// ```
final class RelativeTimeHelper {
  /// The language the relative times are written in.
  @internal
  final FormatLanguage language;
  static const int _daysInFourWeeks = 28;

  /// Relative times in [language]. An app reads it from `Format.relative` or
  /// `Format.languageOf(Language.fr).relative` and never builds one.
  @internal
  const RelativeTimeHelper(this.language);

  /// [value] units of [unit] away, in the past when [value] is negative and
  /// in the future otherwise, 0 included: `format(value: -3, unit: .day)`
  /// gives `3 days ago`, `format(value: 2, unit: .hour)` `in 2 hours`.
  ///
  /// With [numeric] set to [RelativeNumeric.auto], an offset the language
  /// has a word for takes it: `yesterday` for -1 day, `this month` for 0
  /// month, `now` for 0 second, `après-demain` for 2 days in French.
  String format({
    required int value,
    required TimeUnit unit,
    FormatStyle style = .long,
    RelativeNumeric numeric = .always,
  }) {
    final data = language.cldr;
    final relative = data.relative.of(unit).of(style);
    if (numeric == .auto) {
      final phrase = relative.phrase(value);
      if (phrase != null) return phrase;
    }
    final numbers = language.decimalFormat;
    return data.plural(
      forms: value < 0 ? relative.past : relative.future,
      number: numbers.format(value.abs()),
      symbols: numbers.symbols,
    );
  }

  /// [time] from [now], the current time when it is left out, in the
  /// largest unit that fits.
  ///
  /// Under a minute counts seconds, or is `now` with [numeric] left on
  /// [RelativeNumeric.auto]; under an hour counts minutes; the same
  /// calendar day counts hours; then come calendar days under a week, weeks
  /// under four weeks, calendar months under a year, and calendar years. So
  /// 23:00 the day before is `yesterday` at 1:00, and any day of last year
  /// is `last year`.
  ///
  /// The calendar days are counted in the time zone of [now]: a UTC [time]
  /// compared with a local [now] is first moved to local time.
  ///
  /// ```dart
  /// final now = DateTime(2026, 11, 27, 12);
  /// Format.relative.from(time: DateTime(2026, 11, 26, 9), now: now); // hier
  /// Format.relative.from(time: DateTime(2026, 12, 4), now: now);     // la semaine prochaine
  /// ```
  String from({
    required DateTime time,
    DateTime? now,
    FormatStyle style = .long,
    RelativeNumeric numeric = .auto,
  }) {
    final reference = now ?? DateTime.now();
    final moment = reference.isUtc ? time.toUtc() : time.toLocal();
    final distance = moment.difference(reference);
    if (distance.inSeconds.abs() < Duration.secondsPerMinute) {
      final seconds = numeric == .auto ? 0 : distance.inSeconds;
      return format(
        value: seconds,
        unit: .second,
        style: style,
        numeric: numeric,
      );
    }
    if (distance.inMinutes.abs() < Duration.minutesPerHour) {
      return format(
        value: distance.inMinutes,
        unit: .minute,
        style: style,
        numeric: numeric,
      );
    }
    final days = _calendarDays(from: reference, to: moment);
    if (days == 0) {
      return format(
        value: distance.inHours,
        unit: .hour,
        style: style,
        numeric: numeric,
      );
    }
    if (days.abs() < DateTime.daysPerWeek) {
      return format(value: days, unit: .day, style: style, numeric: numeric);
    }
    final months =
        (moment.year - reference.year) * DateTime.monthsPerYear +
        moment.month -
        reference.month;
    if (days.abs() < _daysInFourWeeks || months == 0) {
      return format(
        value: days ~/ DateTime.daysPerWeek,
        unit: .week,
        style: style,
        numeric: numeric,
      );
    }
    if (months.abs() < DateTime.monthsPerYear) {
      return format(
        value: months,
        unit: .month,
        style: style,
        numeric: numeric,
      );
    }
    return format(
      value: moment.year - reference.year,
      unit: .year,
      style: style,
      numeric: numeric,
    );
  }

  /// The calendar days from the day of [from] to the day of [to], negative
  /// when [to] comes first, counted in UTC so that a change of daylight
  /// saving time does not shorten a day.
  static int _calendarDays({required DateTime from, required DateTime to}) =>
      DateTime.utc(
        to.year,
        to.month,
        to.day,
      ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;
}
