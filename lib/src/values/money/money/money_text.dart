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

import 'package:fiber_app/src/values/money/currency/currency.g.dart';
import 'package:meta/meta.dart';

/// [minorUnits] minor units of [currency] written with the code and the
/// digits of the currency, such as `EUR 12.50`, `JPY 1234` or `KWD -0.005`.
///
/// `Money.toString` and the errors that report an amount write it alike.
///
/// ```dart
/// moneyText(1250, .eur); // 'EUR 12.50'
/// ```
@internal
String moneyText({required int minorUnits, required Currency currency}) {
  final digits = currency.digits;
  final units = BigInt.from(minorUnits)
      .abs()
      .toString()
      .padLeft(digits + 1, '0');
  final sign = minorUnits < 0 ? '-' : '';
  if (digits == 0) return '${currency.code} $sign$units';
  final split = units.length - digits;
  return '${currency.code} $sign${units.substring(0, split)}.'
      '${units.substring(split)}';
}
