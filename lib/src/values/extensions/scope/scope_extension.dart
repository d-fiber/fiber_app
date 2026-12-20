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

/// Runs a function on any value in the middle of an expression.
///
/// ```dart
/// final label = tasks.length.let((count) => '$count tasks');
/// final label = input.trim().takeIf((text) => text.length >= 3) ?? S.search.tooShort;
/// ```
extension ScopeExtension<T extends Object> on T {
  /// What [transform] makes of this value.
  ///
  /// After `?.`, [transform] runs only when the value is not `null`:
  /// `task.note?.let((note) => Text(note))`, or `task.note?.let(Text.new)`.
  R let<R>(R Function(T value) transform) => transform(this);

  /// This value, after [action] ran with it, for a side effect such as a
  /// log in the middle of a chain.
  ///
  /// ```dart
  /// final task = parse(raw).also((task) => log.tasks.parsed(id: task.id));
  /// ```
  T also(void Function(T value) action) {
    action(this);
    return this;
  }

  /// This value when [test] accepts it, else `null`.
  ///
  /// ```dart
  /// final query = typed.trim().takeIf((text) => text.isNotEmpty);
  /// ```
  T? takeIf(bool Function(T value) test) => test(this) ? this : null;

  /// This value unless [test] accepts it, else `null`.
  ///
  /// ```dart
  /// final name = contact.name.takeUnless((name) => name == contact.phone);
  /// ```
  T? takeUnless(bool Function(T value) test) => test(this) ? null : this;
}

/// Transforms a value that may be `null` without `?.`.
extension NullableScopeExtension<T extends Object> on T? {
  /// What [transform] makes of this value, or `null` when there is none.
  ///
  /// Unlike `?.let`, it does not cut the rest of the chain, so a helper
  /// can follow it:
  ///
  /// ```dart
  /// String get cost => task.let((task) => Format.currency.format(money: task.cost)).orEmpty;
  /// ```
  R? let<R>(R Function(T value) transform) {
    final value = this;
    return value == null ? null : transform(value);
  }
}
