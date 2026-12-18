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

import 'package:fiber_app/src/values/format/cldr/format_style.dart';
import 'package:fiber_app/src/values/format/cldr/measure_unit.dart';
import 'package:fiber_app/src/values/format/errors/format_error.dart';
import 'package:fiber_app/src/values/format/language/format_language.dart';
import 'package:meta/meta.dart';

/// Durations written as a clock, or in words as the language of the app
/// writes them.
///
/// Use it, through `Format.duration`, for the length of a track, a trip or
/// a countdown. Each language has its own words and its own way of joining
/// them: French writes `1 heure et 5 minutes`, German `1 Stunde, 5 Minuten`.
///
/// ```dart
/// Format.duration.clock(duration);  // 1:05:09
/// Format.duration.long(duration: duration);   // 1 heure et 5 minutes
/// Format.duration.short(duration: duration);  // 1 h et 5 min
/// Format.duration.narrow(duration: duration); // 1h 5min
/// ```
final class DurationHelper {
  /// The language the durations are written in.
  @internal
  final FormatLanguage language;

  /// Durations in [language]. An app reads it from `Format.duration` or
  /// `Format.languageOf(Language.fr).duration` and never builds one.
  @internal
  const DurationHelper(this.language);

  /// The duration as a clock shows it: `05:09` under an hour, `1:05:09`
  /// past it, the hours counting on past a day (`48:03:00`), and a minus
  /// sign first when it is negative by a second or more.
  String clock(Duration duration) {
    final sign = duration.inSeconds < 0 ? '-' : '';
    final hours = duration.inHours.abs();
    final minutes = _two(duration.inMinutes.remainder(Duration.minutesPerHour).abs());
    final seconds = _two(duration.inSeconds.remainder(Duration.secondsPerMinute).abs());
    if (hours == 0) return '$sign$minutes:$seconds';
    return '$sign$hours:$minutes:$seconds';
  }

  /// The duration in [style], its [maxUnits] largest units that are not
  /// zero among days, hours, minutes and seconds, joined as the language
  /// joins units; the smaller units are dropped, not rounded.
  ///
  /// A duration under a second is `0 seconds`, and a negative one takes a
  /// minus sign on its first number. Throws an [InvalidMaxUnitsError] when
  /// [maxUnits] is less than 1.
  ///
  /// ```dart
  /// const duration = Duration(days: 2, hours: 3, minutes: 4);
  /// Format.duration.format(duration: duration);              // 2 jours et 3 heures
  /// Format.duration.format(duration: duration, maxUnits: 3); // 2 jours, 3 heures et 4 minutes
  /// ```
  String format({required Duration duration, FormatStyle style = .long, int maxUnits = 2}) {
    if (maxUnits < 1) {
      throw InvalidMaxUnitsError(maxUnits);
    }
    final data = language.cldr;
    final numbers = language.decimalFormat;
    final isNegative = duration.inSeconds < 0;
    final parts = <String>[];
    for (final _UnitCount(:unit, :count) in _UnitCount.largestOf(duration: duration, maxUnits: maxUnits)) {
      final isSigned = parts.isEmpty && isNegative;
      parts.add(
        data.plural(
          forms: data.units.of(unit).of(style),
          number: numbers.format(isSigned ? -count : count),
          symbols: numbers.symbols,
          isNumberNeeded: isSigned,
        ),
      );
    }
    if (parts.isEmpty) {
      return data.plural(forms: data.units.second.of(style), number: numbers.format(0), symbols: numbers.symbols);
    }
    return data.unitLists.of(style).join(parts);
  }

  /// The duration with every word spelled: `1 heure et 5 minutes`.
  String long({required Duration duration, int maxUnits = 2}) => format(duration: duration, maxUnits: maxUnits);

  /// The duration with abbreviated units: `1 h et 5 min`, `1 hr, 5 min`.
  String short({required Duration duration, int maxUnits = 2}) =>
      format(duration: duration, style: .short, maxUnits: maxUnits);

  /// The duration with symbols only: `1h 5min` in French, `1h 5m` in English.
  String narrow({required Duration duration, int maxUnits = 2}) =>
      format(duration: duration, style: .narrow, maxUnits: maxUnits);

  static String _two(int value) => value.toString().padLeft(2, '0');
}

/// How many whole units of one kind a duration holds once the larger units
/// are taken out, such as the 5 minutes of 1 hour and 5 minutes.
final class _UnitCount {
  /// The unit counted.
  final MeasureUnit unit;

  /// How many of [unit], 0 or more.
  final int count;

  const _UnitCount({required this.unit, required this.count});

  /// The [maxUnits] largest units of [duration] that are not zero, among
  /// its days, hours, minutes and seconds, each counted without its sign.
  static Iterable<_UnitCount> largestOf({required Duration duration, required int maxUnits}) => [
    _UnitCount(unit: .day, count: duration.inDays.abs()),
    _UnitCount(unit: .hour, count: duration.inHours.remainder(Duration.hoursPerDay).abs()),
    _UnitCount(unit: .minute, count: duration.inMinutes.remainder(Duration.minutesPerHour).abs()),
    _UnitCount(unit: .second, count: duration.inSeconds.remainder(Duration.secondsPerMinute).abs()),
  ].where((part) => part.count > 0).take(maxUnits);
}
