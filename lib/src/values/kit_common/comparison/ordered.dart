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

import 'package:meta/meta.dart';

/// The comparisons of a value ordered by [compareTo]: the four operators,
/// [min], [max] and [clamp].
///
/// `Money`, `DataSize`, `Temperature` and every `Quantity` mix it in, so
/// they compare alike. Each comparison throws what [compareTo] throws, such
/// as a `CurrencyMismatchError` for two amounts in different currencies.
@internal
mixin Ordered<T extends Ordered<T>> implements Comparable<T> {
  /// Whether this value is less than [other].
  bool operator <(T other) => compareTo(other) < 0;

  /// Whether this value is at most [other].
  bool operator <=(T other) => compareTo(other) <= 0;

  /// Whether this value is more than [other].
  bool operator >(T other) => compareTo(other) > 0;

  /// Whether this value is at least [other].
  bool operator >=(T other) => compareTo(other) >= 0;

  /// The smaller of this value and [other], this one when they are equal.
  T min(T other) => this <= other ? _self : other;

  /// The larger of this value and [other], this one when they are equal.
  T max(T other) => this >= other ? _self : other;

  /// [lower] when this value is below it, [upper] when it is above it, and
  /// this value otherwise; [upper] wins when [lower] is above it.
  ///
  /// ```dart
  /// Mass.grams(1).clamp(lower: Mass.kilograms(1), upper: Mass.kilograms(5)); // 1 kg
  /// ```
  T clamp({required T lower, required T upper}) => max(lower).min(upper);

  /// This value, typed as the class that mixes [Ordered] in.
  T get _self => this as T;
}
