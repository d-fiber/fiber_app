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

/// [value] as a single quoted Dart literal, the invisible characters
/// written as escapes so that a reader of the generated file sees them.
///
/// ```dart
/// dartLiteral("l'an"); // 'l\'an'
/// dartLiteral('1 h'); // '1\u{A0}h'
/// ```
@internal
String dartLiteral(String value) {
  final buffer = StringBuffer("'");
  for (final rune in value.runes) {
    if (rune == _backslash) {
      buffer.write(r'\\');
    } else if (rune == _quote) {
      buffer.write(r"\'");
    } else if (rune == _dollar) {
      buffer.write(r'\$');
    } else if (_isInvisible(rune)) {
      buffer.write('\\u{${rune.toRadixString(16).toUpperCase()}}');
    } else {
      buffer.writeCharCode(rune);
    }
  }
  buffer.write("'");
  return buffer.toString();
}

/// Whether [rune] shows nothing on screen: a control character, a no-break
/// or a zero-width space, a joiner, a direction mark or a byte order mark.
bool _isInvisible(int rune) =>
    rune < 0x20 ||
    (rune >= 0x7F && rune <= 0xA0) ||
    rune == 0xAD ||
    (rune >= 0x200B && rune <= 0x200F) ||
    (rune >= 0x2028 && rune <= 0x202F) ||
    (rune >= 0x2060 && rune <= 0x206F) ||
    rune == 0xFEFF;

/// The code point of `\`.
const int _backslash = 0x5C;

/// The code point of `'`.
const int _quote = 0x27;

/// The code point of `$`.
const int _dollar = 0x24;
