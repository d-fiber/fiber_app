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

/// Why a text cannot name a member of a Dart class.
///
/// The builder turns the `name` of each view and each folder into a member
/// of `context.navigator`, and stops the build with the [description] of
/// the problem when Dart would not accept it.
///
/// ```dart
/// IdentifierProblem.of('class');    // IdentifierProblem.reservedWord
/// IdentifierProblem.of('shopCart'); // null
/// ```
enum IdentifierProblem {
  /// The text is empty.
  empty('is empty'),

  /// The text is a reserved word of Dart, such as `class`.
  reservedWord('is a reserved word of Dart'),

  /// The text starts with a digit, such as `2fa`.
  leadingDigit('starts with a digit'),

  /// The text holds a space, an accent, a `$` or another character the
  /// generated code cannot write: a `$` would start an interpolation in the
  /// path of the route.
  foreignCharacter('holds characters other than ASCII letters, digits and _');

  /// The problem as the end of a sentence about the text: `is empty`.
  final String description;

  const IdentifierProblem(this.description);

  /// The problem of [text], `null` when it can name a member.
  static IdentifierProblem? of(String text) => switch (text) {
    '' => empty,
    _ when _reservedWords.contains(text) => reservedWord,
    _ when text.startsWith(_digit) => leadingDigit,
    _ when !_identifier.hasMatch(text) => foreignCharacter,
    _ => null,
  };
}

/// A digit, which cannot start a name.
final RegExp _digit = RegExp('[0-9]');

/// A name made of letters, digits, `_` and `$`, not starting with a digit.
final RegExp _identifier = RegExp(r'^[a-zA-Z_][a-zA-Z0-9_]*$');

/// The reserved words of Dart, which cannot name a member.
const List<String> _reservedWords = [
  'assert',
  'break',
  'case',
  'catch',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'else',
  'enum',
  'extends',
  'false',
  'final',
  'finally',
  'for',
  'if',
  'in',
  'is',
  'new',
  'null',
  'rethrow',
  'return',
  'super',
  'switch',
  'this',
  'throw',
  'true',
  'try',
  'var',
  'void',
  'while',
  'with',
];
