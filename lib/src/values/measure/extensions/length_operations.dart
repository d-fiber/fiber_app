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

import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:fiber_app/src/values/measure/quantities/area.dart';
import 'package:fiber_app/src/values/measure/quantities/length.dart';
import 'package:fiber_app/src/values/measure/quantities/speed.dart';
import 'package:fiber_app/src/values/measure/time/duration_seconds.dart';

/// The measures a [Length] gives with a duration, a speed or another
/// length.
///
/// ```dart
/// Length.kilometers(42.195).per(const Duration(hours: 2));     // 5.86... m/s
/// Length.meters(4).by(Length.meters(2.5));                     // 10 m²
/// Length.kilometers(120).at(Speed.kilometersPerHour(80));      // 1:30:00
/// ```
extension LengthOperationsExtension on Length {
  /// The speed that covers this length in [duration], in meters per
  /// second.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [duration] is zero.
  Speed per(Duration duration) => Speed.metersPerSecond(
    baseValue / divisorSecondsOf(duration: duration, measure: '$this'),
  );

  /// The area of a rectangle of this length by [other], in square meters.
  Area by(Length other) => Area.squareMeters(baseValue * other.baseValue);

  /// How long this length takes at [speed], to the nearest microsecond.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [speed] is zero and a
  /// [DurationOverflowError] when the time does not fit in a `Duration`.
  Duration at(Speed speed) {
    if (speed.isZero) {
      throw MeasureDivisionByZeroError('$this');
    }
    return durationOfSeconds(baseValue / speed.baseValue);
  }
}
