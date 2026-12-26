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

import 'package:fiber_app/src/values/kit_common/errors/kit_error.dart';
import 'package:fiber_app/src/values/money/amounts/money_text.dart';
import 'package:fiber_app/src/values/money/currency/currency.g.dart';

part 'money_errors/currency_mismatch_error.dart';
part 'money_errors/invalid_amount_error.dart';
part 'money_errors/money_division_by_zero_error.dart';
part 'money_errors/money_overflow_error.dart';

/// A mistake in a computation on `Money`, thrown instead of a wrong amount.
///
/// Money that silently mixes euros with dollars, divides by zero or reads
/// `12,5O` as twelve euros would put a wrong figure on a bill. Each case
/// is a subclass, so a caller can match the one it expects. A bad share
/// throws an `InvalidRatiosError` or an `InvalidPartsError` instead, which
/// the measures throw too:
///
/// ```dart
/// try {
///   Money.parse(text: input, currency: .eur);
/// } on InvalidAmountError catch (error) {
///   showError(error.text);
/// }
/// ```
sealed class MoneyError extends KitError {}
