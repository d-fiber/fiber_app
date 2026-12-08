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

import 'package:fiber_app/src/values/format/errors/format_error.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:fiber_app/src/values/format/time/date_style.dart';
import 'package:fiber_app/src/values/format/time/time_style.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

/// Dates and times written as the language of the app writes them.
///
/// Use it, through `Format.date`, for any date or time a screen shows: the
/// shortcuts ([short], [long], [time]...) cover the common cases, and
/// [format] takes any [DateStyle] and [TimeStyle] for the others. Each
/// language orders the fields and adds its own words.
///
/// A date is written with the fields it holds, never moved to another time
/// zone: a UTC `DateTime` shows its UTC time, so call `toLocal()` on a
/// moment from an API first.
///
/// Every method throws an [UnsupportedYearError] for a date before the
/// year 1. The first date loads the names of the days and months, so
/// nothing needs to run before it.
///
/// ```dart
/// Format.date.short(date); // 27/11/2026 in French, 11/27/2026 in English
/// Format.date.long(date);  // vendredi 27 novembre 2026
/// Format.date.time(date);  // 14:05 in French, 2:05 PM in English
/// Format.date.format(moment: date, date: .abbrMonthWeekdayDay, time: .hourMinute);
/// // ven. 27 nov. 14:05
/// ```
final class DateHelper {
  /// The language the dates are written in.
  @internal
  final FormatLanguage language;

  /// The formats of [format] already built, by language and styles, since
  /// building one costs more than writing a date.
  static final Map<String, DateFormat> _styleFormats = {};

  /// The formats of [pattern] already built, by language and pattern.
  static final Map<String, DateFormat> _patternFormats = {};

  /// The format of [iso], the same in every language.
  static final DateFormat _isoFormat = DateFormat('yyyy-MM-dd');

  /// Dates in [language]. An app reads it from `Format.date` or
  /// `Format.languageOf(Language.fr).date` and never builds one.
  @internal
  const DateHelper(this.language);

  /// [moment] written with the fields of [date], then those of [time], each
  /// arranged as the language arranges them; the date in figures when both
  /// are left out.
  String format({required DateTime moment, DateStyle? date, TimeStyle? time}) {
    _checkYear(moment);
    final locale = language.dateLocale;
    final formatter = _styleFormats.putIfAbsent(
      '$locale ${date?.name} ${time?.name}',
      () => _build(locale: locale, date: date, time: time),
    );
    return formatter.format(moment);
  }

  /// The date in figures: `27/11/2026`.
  String short(DateTime date) => format(moment: date, date: .yearNumMonthDay);

  /// The date with a short month: `27 nov. 2026`.
  String medium(DateTime date) => format(moment: date, date: .yearAbbrMonthDay);

  /// The date in words, with the day of the week:
  /// `vendredi 27 novembre 2026`.
  String long(DateTime date) =>
      format(moment: date, date: .yearMonthWeekdayDay);

  /// The time, on a 24 or 12 hour clock as the language uses: `14:05`,
  /// `2:05 PM`.
  String time(DateTime date) => format(moment: date, time: .hourMinute);

  /// The date in figures and the time: `27/11/2026 14:05`.
  String dateTime(DateTime date) =>
      format(moment: date, date: .yearNumMonthDay, time: .hourMinute);

  /// The day and the month: `27 novembre`.
  String dayMonth(DateTime date) => format(moment: date, date: .monthDay);

  /// The month and the year: `novembre 2026`.
  String monthYear(DateTime date) => format(moment: date, date: .yearMonth);

  /// The day of the week: `vendredi`.
  String weekday(DateTime date) => format(moment: date, date: .weekday);

  /// The date written with a fixed [pattern], for the rare case no
  /// [DateStyle] fits: `pattern(date: date, pattern: 'EEE d MMM')` gives
  /// `ven. 27 nov.`.
  ///
  /// The fields keep the order of [pattern] in every language, so prefer
  /// [format] when you can.
  String pattern({required DateTime date, required String pattern}) {
    _checkYear(date);
    final locale = language.dateLocale;
    return _patternFormats
        .putIfAbsent('$locale $pattern', () => DateFormat(pattern, locale))
        .format(date);
  }

  /// The date as ISO 8601 writes it, the same in every language:
  /// `2026-11-27`.
  String iso(DateTime date) {
    _checkYear(date);
    return _isoFormat.format(date);
  }

  /// A format of [locale] with the fields of [date], then those of [time],
  /// or the date in figures when both are `null`.
  static DateFormat _build({
    required String locale,
    required DateStyle? date,
    required TimeStyle? time,
  }) {
    final formatter = DateFormat(null, locale);
    if (date != null) {
      formatter.addPattern(date.skeleton);
    }
    if (time != null) {
      formatter.addPattern(time.skeleton);
    }
    if (date == null && time == null) {
      formatter.addPattern(DateStyle.yearNumMonthDay.skeleton);
    }
    return formatter;
  }

  /// Throws an [UnsupportedYearError] when [date] falls before the year 1.
  static void _checkYear(DateTime date) {
    if (date.year < 1) {
      throw UnsupportedYearError(date);
    }
  }
}
