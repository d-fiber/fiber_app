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

import 'package:fiber_app/src/values/format/time/moment_style.dart';

/// The fields a date shows, for `Format.date.format`.
///
/// A style names the fields, not their order: each language arranges them
/// and adds its own words, so [yearMonthWeekdayDay] gives
/// `vendredi 27 novembre 2026` in French and `Friday, November 27, 2026` in
/// English. Add a `TimeStyle` to show the time too.
///
/// ```dart
/// Format.date.format(moment: date, date: .yearAbbrMonthDay); // 27 nov. 2026
/// Format.date.format(moment: date, date: .abbrQuarter);      // T4
/// ```
enum DateStyle implements MomentStyle {
  /// The day of the month: `27`.
  day('d'),

  /// The abbreviated day of the week: `ven.`, `Fri`.
  abbrWeekday('E'),

  /// The day of the week: `vendredi`, `Friday`.
  weekday('EEEE'),

  /// The abbreviated month on its own, as a calendar heading writes it:
  /// `nov.`, `Nov`.
  abbrStandaloneMonth('LLL'),

  /// The month on its own, as a calendar heading writes it: `novembre`.
  standaloneMonth('LLLL'),

  /// The month in figures: `11`.
  numMonth('M'),

  /// The day and the month in figures: `27/11`, `11/27`.
  numMonthDay('Md'),

  /// The day of the week, the day and the month in figures: `ven. 27/11`.
  numMonthWeekdayDay('MEd'),

  /// The abbreviated month: `nov.`, `Nov`.
  abbrMonth('MMM'),

  /// The day and the abbreviated month: `27 nov.`, `Nov 27`.
  abbrMonthDay('MMMd'),

  /// The abbreviated day of the week, the day and the abbreviated month:
  /// `ven. 27 nov.`, `Fri, Nov 27`.
  abbrMonthWeekdayDay('MMMEd'),

  /// The month: `novembre`, `November`.
  month('MMMM'),

  /// The day and the month: `27 novembre`, `November 27`.
  monthDay('MMMMd'),

  /// The day of the week, the day and the month: `vendredi 27 novembre`.
  monthWeekdayDay('MMMMEEEEd'),

  /// The abbreviated quarter: `T4`, `Q4`.
  abbrQuarter('QQQ'),

  /// The quarter: `4e trimestre`, `4th quarter`.
  quarter('QQQQ'),

  /// The year: `2026`.
  year('y'),

  /// The month and the year in figures: `11/2026`.
  yearNumMonth('yM'),

  /// The date in figures: `27/11/2026`, `11/27/2026`.
  yearNumMonthDay('yMd'),

  /// The day of the week and the date in figures: `ven. 27/11/2026`.
  yearNumMonthWeekdayDay('yMEd'),

  /// The abbreviated month and the year: `nov. 2026`.
  yearAbbrMonth('yMMM'),

  /// The date with an abbreviated month: `27 nov. 2026`, `Nov 27, 2026`.
  yearAbbrMonthDay('yMMMd'),

  /// The date with an abbreviated day of the week and month:
  /// `ven. 27 nov. 2026`.
  yearAbbrMonthWeekdayDay('yMMMEd'),

  /// The month and the year: `novembre 2026`.
  yearMonth('yMMMM'),

  /// The date in words: `27 novembre 2026`, `November 27, 2026`.
  yearMonthDay('yMMMMd'),

  /// The date in words with the day of the week:
  /// `vendredi 27 novembre 2026`.
  yearMonthWeekdayDay('yMMMMEEEEd'),

  /// The abbreviated quarter and the year: `T4 2026`.
  yearAbbrQuarter('yQQQ'),

  /// The quarter and the year: `4e trimestre 2026`.
  yearQuarter('yQQQQ');

  @override
  final String skeleton;

  const DateStyle(this.skeleton);
}
