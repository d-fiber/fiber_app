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

import 'package:fiber_app/src/values/kit_common/arithmetic/rounding_mode.dart';
import 'package:fiber_app/src/values/kit_common/errors/invalid_parts_error.dart';
import 'package:fiber_app/src/values/kit_common/errors/invalid_ratios_error.dart';
import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:fiber_app/src/values/measure/numbers/shares.dart';

/// Business rounding and sharing of a `Duration`, exact on its
/// microseconds.
///
/// ```dart
/// const Duration(minutes: 22).roundTo(step: const Duration(minutes: 5));           // 0:20:00
/// const Duration(minutes: 22).roundTo(step: const Duration(minutes: 15), rounding: .up); // 0:30:00
/// const Duration(hours: 1).split(7);                                         // shares adding up to an hour
/// ```
extension DurationRoundingExtension on Duration {
  /// This duration brought to a whole number of [step]s by [rounding], such
  /// as a time billed by the started quarter of an hour with
  /// `rounding: .up`.
  ///
  /// Throws an [InvalidStepError] unless [step] is above zero.
  Duration roundTo({required Duration step, RoundingMode rounding = .halfEven}) {
    if (step <= Duration.zero) {
      throw InvalidStepError('$step');
    }
    final stepMicroseconds = BigInt.from(step.inMicroseconds);
    final count = rounding.divide(numerator: BigInt.from(inMicroseconds), denominator: stepMicroseconds);
    return Duration(microseconds: (count * stepMicroseconds).toInt());
  }

  /// This duration shared in proportion to [ratios] in whole microseconds,
  /// which add up to this duration.
  ///
  /// Throws an [InvalidRatiosError] when [ratios] is empty, holds a
  /// negative ratio or adds up to zero.
  List<Duration> allocate(List<int> ratios) => [
    for (final share in sharesOf(total: BigInt.from(inMicroseconds), ratios: ratios))
      Duration(microseconds: share.toInt()),
  ];

  /// This duration shared in [parts] equal shares of whole microseconds,
  /// which add up to this duration.
  ///
  /// Throws an [InvalidPartsError] when [parts] is less than 1.
  List<Duration> split(int parts) => allocate(equalRatios(parts));
}
