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
import 'package:meta/meta.dart';

/// [duration] in seconds, its microseconds included.
@internal
double secondsOf(Duration duration) =>
    duration.inMicroseconds / Duration.microsecondsPerSecond;

/// The seconds a derived operation divides by: those of [duration], or a
/// [MeasureDivisionByZeroError] for [measure] when [duration] is zero.
@internal
double divisorSecondsOf({required Duration duration, required String measure}) {
  if (duration == Duration.zero) {
    throw MeasureDivisionByZeroError(measure);
  }
  return secondsOf(duration);
}

/// [seconds] as a `Duration`, rounded to the nearest microsecond.
///
/// Throws a [DurationOverflowError] when [seconds] is not finite or lies
/// beyond what a `Duration` holds.
@internal
Duration durationOfSeconds(double seconds) {
  final microseconds = seconds * Duration.microsecondsPerSecond;
  if (!microseconds.isFinite || microseconds.abs() >= _largestMicroseconds) {
    throw DurationOverflowError(seconds);
  }
  return Duration(microseconds: microseconds.round());
}

/// The count of microseconds from which a `double` stops holding every
/// whole number, 2^53, kept as the limit on the VM and on the web alike.
const double _largestMicroseconds = 9007199254740992;
