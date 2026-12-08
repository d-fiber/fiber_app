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

import 'package:fiber_app/src/values/format/cldr/by_style.dart';
import 'package:fiber_app/src/values/format/cldr/relative_unit.dart';
import 'package:fiber_app/src/values/format/time/time_unit.dart';
import 'package:meta/meta.dart';

/// The relative times of one language, for each [TimeUnit] in the three
/// styles, from the date fields of Unicode CLDR.
@immutable
final class RelativeTimeData {
  /// The relative times in seconds: `in 5 seconds`, `now`.
  final ByStyle<RelativeUnit> second;

  /// The relative times in minutes: `5 minutes ago`.
  final ByStyle<RelativeUnit> minute;

  /// The relative times in hours: `in 2 hours`.
  final ByStyle<RelativeUnit> hour;

  /// The relative times in days: `yesterday`, `in 3 days`.
  final ByStyle<RelativeUnit> day;

  /// The relative times in weeks: `last week`.
  final ByStyle<RelativeUnit> week;

  /// The relative times in months: `next month`.
  final ByStyle<RelativeUnit> month;

  /// The relative times in quarters: `last quarter`.
  final ByStyle<RelativeUnit> quarter;

  /// The relative times in years: `this year`.
  final ByStyle<RelativeUnit> year;

  /// The relative times of every unit.
  const RelativeTimeData({
    required this.second,
    required this.minute,
    required this.hour,
    required this.day,
    required this.week,
    required this.month,
    required this.quarter,
    required this.year,
  });

  /// The relative times of [unit].
  ByStyle<RelativeUnit> of(TimeUnit unit) => switch (unit) {
    .second => second,
    .minute => minute,
    .hour => hour,
    .day => day,
    .week => week,
    .month => month,
    .quarter => quarter,
    .year => year,
  };
}
