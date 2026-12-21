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

/// A helper of a plain value was given a size it cannot work with.
///
/// `chunked`, `truncated`, `initials` and `startOfWeek` throw it, so one
/// `on` clause catches them all:
///
/// ```dart
/// try {
///   rows = items.chunked(columns);
/// } on ExtensionError catch (error) {
///   log.error(error.message);
/// }
/// ```
sealed class ExtensionError extends KitError {}

/// `chunked` was asked for lists of fewer than one item.
final class InvalidChunkSizeError extends ExtensionError {
  /// The size that was asked.
  final int size;

  /// An error for lists of [size] items.
  InvalidChunkSizeError(this.size);

  @override
  String get message => 'Cannot cut in lists of $size items: at least 1 is needed.';
}

/// `truncated` or `initials` was given a `max` below the smallest it
/// accepts.
final class InvalidMaxError extends ExtensionError {
  /// The max that was given.
  final int max;

  /// The smallest max accepted: 0 for `truncated`, 1 for `initials`.
  final int minimum;

  /// An error for [max], below [minimum].
  InvalidMaxError({required this.max, required this.minimum});

  @override
  String get message => 'Cannot keep at most $max: at least $minimum is needed.';
}

/// `startOfWeek` was given a first day that is not a weekday, from
/// `DateTime.monday` (1) to `DateTime.sunday` (7).
final class InvalidWeekdayError extends ExtensionError {
  /// The day that was given.
  final int day;

  /// An error for the day [day].
  InvalidWeekdayError(this.day);

  @override
  String get message => 'Cannot start a week on day $day: use DateTime.monday to DateTime.sunday (1 to 7).';
}
