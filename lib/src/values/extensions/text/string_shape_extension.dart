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

import 'package:characters/characters.dart';
import 'package:fiber_app/src/values/extensions/errors/extension_error.dart';

/// Shapes a text for a screen, counting in characters as a reader sees
/// them: an accented letter or an emoji such as 👩‍👩‍👧 is one character, never
/// cut in two.
extension StringShapeExtension on String {
  static final RegExp _spaces = RegExp(r'\s+', unicode: true);

  /// This text with its first character in upper case, the rest as it is.
  ///
  /// It follows no language: `istanbul` gives `Istanbul`, and `ß` stays as
  /// it is.
  ///
  /// ```dart
  /// 'école'.capitalized; // École
  /// ```
  String get capitalized {
    final letters = characters;
    if (letters.isEmpty) return this;
    return '${letters.first.toUpperCase()}${letters.skip(1)}';
  }

  /// This text cut to at most [max] characters, [ellipsis] included, with
  /// the white space before the ellipsis removed; the text as it is when it
  /// is short enough.
  ///
  /// When [max] leaves no room past the ellipsis, the text is cut at [max]
  /// characters without it. Throws an [InvalidMaxError] when [max] is
  /// negative.
  ///
  /// ```dart
  /// 'Hello world'.truncated(max: 7); // Hello…
  /// ```
  String truncated({required int max, String ellipsis = '…'}) {
    if (max < 0) throw InvalidMaxError(max: max, minimum: 0);
    final letters = characters;
    if (letters.length <= max) return this;
    final ellipsisLength = ellipsis.characters.length;
    if (max <= ellipsisLength) return letters.take(max).toString();
    return '${letters.take(max - ellipsisLength).toString().trimRight()}$ellipsis';
  }

  /// The first character of each of the first [max] words, in upper case,
  /// for an avatar; `''` for a blank text.
  ///
  /// Words are split on white space, so `Jean-Luc Picard` gives `JP`.
  /// Throws an [InvalidMaxError] when [max] is less than 1.
  ///
  /// ```dart
  /// 'Ada King Lovelace'.initials(); // AK
  /// ```
  String initials({int max = 2}) {
    if (max < 1) throw InvalidMaxError(max: max, minimum: 1);
    final words = trim().split(_spaces).where((word) => word.isNotEmpty).take(max);
    return words.map((word) => word.characters.first.toUpperCase()).join();
  }
}
