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

/// The ratios given to `allocate` share nothing: the list is empty, holds a
/// negative ratio or adds up to zero.
///
/// `allocate` on a `Money`, a `Quantity`, a `DataSize` or a `Duration`
/// throws it, so one `on` clause catches a bad share of an amount and of a
/// measure alike:
///
/// ```dart
/// try {
///   bill.allocate(shares);
/// } on InvalidRatiosError catch (error) {
///   showError('Cannot share by ${error.ratios}');
/// }
/// ```
final class InvalidRatiosError extends KitError {
  /// The ratios that were given, in their order.
  final List<int> ratios;

  /// An error for the ratios [ratios].
  InvalidRatiosError(this.ratios);

  @override
  String get message =>
      'Cannot allocate by $ratios: the ratios must not be negative and must '
      'add up to more than 0.';
}

/// `split` was asked for fewer than one part.
///
/// `split` on a `Money`, a `Quantity`, a `DataSize` or a `Duration` throws
/// it.
final class InvalidPartsError extends KitError {
  /// The count of parts that was asked.
  final int parts;

  /// An error for a split in [parts] parts.
  InvalidPartsError(this.parts);

  @override
  String get message => 'Cannot split in $parts parts: at least 1 is needed.';
}
