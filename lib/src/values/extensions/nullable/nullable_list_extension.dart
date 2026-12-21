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

/// Fallbacks and checks of a list that may be `null`.
extension NullableListExtension<T> on List<T>? {
  /// This list, or an empty list when there is none.
  ///
  /// The empty list cannot be changed: use `[...?items]` for a list to add
  /// to.
  List<T> get orEmpty => this ?? const [];

  /// Whether there is no list, or an empty one.
  bool get isNullOrEmpty {
    final items = this;
    return items == null || items.isEmpty;
  }

  /// Whether there is a list of at least one item.
  bool get isNotNullOrEmpty => !isNullOrEmpty;
}

/// The fallback of a whole number that may be `null`.
extension NullableIntExtension on int? {
  /// This number, or `0` when there is none.
  int get orZero => this ?? 0;
}

/// The fallback of a decimal number that may be `null`.
extension NullableDoubleExtension on double? {
  /// This number, or `0.0` when there is none.
  double get orZero => this ?? 0.0;
}
