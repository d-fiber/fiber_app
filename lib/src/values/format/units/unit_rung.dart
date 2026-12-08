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

import 'package:fiber_app/src/values/format/numbers/decimal_digits.dart';
import 'package:fiber_app/src/values/format/units/measure_unit.dart';
import 'package:meta/meta.dart';

/// One rung of a ladder of units, such as the milliliter, the liter and the
/// cubic meter: a measure counted in [unit], the decimals it shows, and how
/// many of [unit] make one of the next, larger rung.
///
/// `UnitHelper` writes a measure on the first rung whose value, once
/// rounded, stays under [next], so 999.6 milliliters climb to `1.0 L`
/// instead of showing `1,000 ml`.
@internal
final class UnitRung {
  /// The unit the measure is written in on this rung.
  final MeasureUnit unit;

  /// The measure counted in [unit].
  final double value;

  /// The decimals the number shows on this rung.
  final int digits;

  /// How many of [unit] make one of the next rung, `null` for the top one.
  final int? next;

  /// The measure as [value] of [unit], shown with [digits] decimals.
  const UnitRung({
    required this.unit,
    required this.value,
    required this.digits,
    this.next,
  });

  /// Whether the measure is written on this rung: its value, once rounded
  /// to [digits], stays under [next], or this is the top rung.
  bool get holdsTheMeasure => switch (next) {
    null => true,
    final next => roundedMagnitude(value: value, digits: digits) < next,
  };
}

/// The magnitude of [value] once rounded to [digits] decimals, which decides
/// whether a measure reaches the next unit.
///
/// A value too large to hold a decimal, `NaN` and infinity are their own
/// magnitude.
@internal
num roundedMagnitude({required num value, required int digits}) {
  final magnitude = value.abs();
  final scale = tenToThe(digits);
  if (!magnitude.isFinite || magnitude * scale >= _exactDoubles) {
    return magnitude;
  }
  final scaled = (magnitude * scale).round();
  return digits == 0 ? scaled : scaled / scale;
}

/// The magnitude from which a double holds no decimal, 2^53.
const double _exactDoubles = 9007199254740992;
