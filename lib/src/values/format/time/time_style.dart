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

/// The fields a time shows, for `Format.date.format`.
///
/// The styles named `hour` follow the clock of the language, 24 hours in
/// French and 12 hours with AM and PM in English; the ones named `hour24`
/// always count 24 hours.
///
/// ```dart
/// Format.date.format(moment: date, time: .hourMinute);                         // 14:05
/// Format.date.format(moment: date, date: .yearNumMonthDay, time: .hourMinute); // 27/11/2026 14:05
/// ```
enum TimeStyle implements MomentStyle {
  /// The hour on a 24 hour clock: `14`.
  hour24('H'),

  /// The hour and the minutes on a 24 hour clock: `14:05`.
  hour24Minute('Hm'),

  /// The hour, the minutes and the seconds on a 24 hour clock: `14:05:09`.
  hour24MinuteSecond('Hms'),

  /// The hour on the clock of the language: `14 h`, `2 PM`.
  hour('j'),

  /// The hour and the minutes on the clock of the language: `14:05`,
  /// `2:05 PM`.
  hourMinute('jm'),

  /// The hour, the minutes and the seconds on the clock of the language:
  /// `14:05:09`, `2:05:09 PM`.
  hourMinuteSecond('jms'),

  /// The minutes: `5`.
  minute('m'),

  /// The minutes and the seconds: `05:09`.
  minuteSecond('ms'),

  /// The seconds: `9`.
  second('s');

  @override
  final String skeleton;

  const TimeStyle(this.skeleton);
}
