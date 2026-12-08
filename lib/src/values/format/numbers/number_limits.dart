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

import 'dart:math' as math;

import 'package:meta/meta.dart';

/// The two numbers that need care before they are written: a negative
/// number that rounds to zero, and a double of 2^63 or more.
@internal
extension NumberLimitsExtension on num {
  /// Whether this number is a finite double of 2^63 or more, too large for
  /// the usual number formats.
  bool get isBeyondInt =>
      this is double && isFinite && abs() >= _largestIntMagnitude;

  /// This number, or 0 when it is a negative number that [digits] decimals
  /// write as zero, so that `-0.0001` is written `0` and not `-0`.
  num withUnsignedZero(int digits) {
    if (this is int || isNaN) return this;
    if (this == 0) return 0;
    final half = 0.5 / math.pow(10, digits);
    return this < 0 && this > -half ? 0 : this;
  }
}

/// 2^63, from which a double no longer fits in an `int`.
const double _largestIntMagnitude = 9223372036854775808;
