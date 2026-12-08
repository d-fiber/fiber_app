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
import 'package:fiber_app/src/values/measure/quantities/energy.dart';
import 'package:fiber_app/src/values/measure/quantities/power.dart';
import 'package:fiber_app/src/values/measure/time/duration_seconds.dart';

/// The measures an [Energy] gives with a duration or a power.
///
/// ```dart
/// Energy.kilowattHours(3).per(const Duration(hours: 2)).kilowatts; // 1.5
/// Energy.kilowattHours(60).at(Power.kilowatts(11));                // 5:27:16.363636
/// ```
extension EnergyOperationsExtension on Energy {
  /// The power that uses or gives this energy in [duration], in watts.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [duration] is zero.
  Power per(Duration duration) => Power.watts(
    baseValue / divisorSecondsOf(duration: duration, measure: '$this'),
  );

  /// How long [power] takes to use or give this energy, to the nearest
  /// microsecond: the time a charger of 11 kW takes to fill 60 kWh.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [power] is zero and a
  /// [DurationOverflowError] when the time does not fit in a `Duration`.
  Duration at(Power power) {
    if (power.isZero) {
      throw MeasureDivisionByZeroError('$this');
    }
    return durationOfSeconds(baseValue / power.baseValue);
  }
}
