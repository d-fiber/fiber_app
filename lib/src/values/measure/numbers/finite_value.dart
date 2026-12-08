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

import 'package:fiber_app/src/values/kit_common/arithmetic/exact_decimal.dart';
import 'package:fiber_app/src/values/measure/errors/measure_error.dart';
import 'package:meta/meta.dart';

/// [value] as a `double`, or a [NonFiniteMeasureError] when it is `NaN` or
/// infinite.
///
/// Every measure goes through it when it is built, so a measure is always
/// a finite number and its equality, hash code and order agree.
@internal
double finiteValue(num value) {
  final number = value.toDouble();
  if (!number.isFinite) {
    throw NonFiniteMeasureError(number);
  }
  return number;
}

/// [value] read as an exact decimal, so 0.1 kilogram is one tenth, or a
/// [NonFiniteMeasureError] when it is `NaN` or infinite.
@internal
ExactDecimal finiteDecimal(num value) =>
    ExactDecimal.ofNum(value) ??
    (throw NonFiniteMeasureError(value.toDouble()));
