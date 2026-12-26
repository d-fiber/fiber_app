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

part 'measure_errors/below_absolute_zero_error.dart';
part 'measure_errors/data_size_overflow_error.dart';
part 'measure_errors/duration_overflow_error.dart';
part 'measure_errors/invalid_step_error.dart';
part 'measure_errors/malformed_measure_error.dart';
part 'measure_errors/measure_division_by_zero_error.dart';
part 'measure_errors/non_finite_measure_error.dart';
part 'measure_errors/unknown_unit_error.dart';

/// A mistake in a computation on a measure, thrown instead of a wrong
/// figure.
///
/// A measure that silently became infinite or a text such as `12 parsecs`
/// read as twelve meters would put a wrong figure on a label or an
/// invoice. Each case is a subclass, so a caller can match the one it
/// expects. A bad share throws an `InvalidRatiosError` or an
/// `InvalidPartsError` instead, which `Money` throws too:
///
/// ```dart
/// try {
///   Length.parse(input);
/// } on UnknownUnitError catch (error) {
///   showError('Unknown unit ${error.unitText}');
/// }
/// ```
sealed class MeasureError extends KitError {}
