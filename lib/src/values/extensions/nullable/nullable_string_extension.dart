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

/// Fallbacks and checks of a text that may be `null`.
///
/// After `?.`, wrap the chain before the helper: `task?.title.orEmpty` is
/// `null` when `task` is, since `?.` skips the rest of the chain, while
/// `(task?.title).orEmpty` is `''`.
///
/// ```dart
/// String get title => (task?.title).orEmpty;
/// bool get hasNote => task.note.isNotNullOrBlank;
/// ```
extension NullableStringExtension on String? {
  /// This text, or `''` when there is none.
  String get orEmpty => this ?? '';

  /// Whether there is no text, or an empty one.
  bool get isNullOrEmpty {
    final text = this;
    return text == null || text.isEmpty;
  }

  /// Whether there is a text of at least one character.
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Whether there is no text, or only white space, as `trim` sees it.
  ///
  /// The spaces of every script count, such as the no-break space;
  /// invisible characters such as the zero-width space do not.
  bool get isNullOrBlank {
    final text = this;
    return text == null || text.trim().isEmpty;
  }

  /// Whether there is a text with something else than white space.
  bool get isNotNullOrBlank => !isNullOrBlank;

  /// This text as it is, or [fallback] when it is `null` or blank.
  ///
  /// ```dart
  /// final name = contact.name.orIfBlank(S.contacts.unknown);
  /// ```
  String orIfBlank(String fallback) {
    final text = this;
    return text == null || text.trim().isEmpty ? fallback : text;
  }

  /// This text as it is, or `null` when it is blank, for a field the user
  /// may leave empty.
  String? get nullIfBlank {
    final text = this;
    return text == null || text.trim().isEmpty ? null : text;
  }
}

/// Whether a text holds only white space.
extension StringBlankExtension on String {
  /// Whether this text is empty or holds only white space, as `trim` sees
  /// it.
  bool get isBlank => trim().isEmpty;

  /// Whether this text holds something else than white space.
  bool get isNotBlank => trim().isNotEmpty;
}
