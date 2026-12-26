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

import 'package:fiber_app/src/values/measure/dimensions/acceleration/acceleration.dart';
import 'package:fiber_app/src/values/measure/dimensions/length/length.dart';
import 'package:fiber_app/src/values/measure/dimensions/speed/speed.dart';
import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:fiber_app/src/values/measure/time/duration_seconds.dart';

/// The measures a [Speed] gives with a duration.
///
/// ```dart
/// Speed.kilometersPerHour(90).over(const Duration(minutes: 5));  // 7500 m
/// Speed.kilometersPerHour(100).per(const Duration(seconds: 8));  // 3.47... m/s²
/// ```
extension SpeedOperationsExtension on Speed {
  /// The length covered at this speed during [duration], in meters.
  Length over(Duration duration) => Length.meters(baseValue * secondsOf(duration));

  /// The acceleration that reaches this speed from rest in [duration], in
  /// meters per second squared.
  ///
  /// Throws a [MeasureDivisionByZeroError] when [duration] is zero.
  Acceleration per(Duration duration) =>
      Acceleration.metersPerSecondSquared(perSecond(amount: baseValue, duration: duration, measure: '$this'));
}
