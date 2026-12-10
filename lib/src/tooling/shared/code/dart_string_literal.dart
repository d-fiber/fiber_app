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

/// How a generated file writes a text as a Dart string literal between
/// single quotes.
///
/// Every style escapes `\`, `'` and `$`, so the literal reads back as the
/// text. They differ by what they do with the characters a reader cannot
/// see:
///
/// - [plain] keeps them as they are, for the paths of the assets;
/// - [visible] writes the invisible ones as `\u{A0}`, for the phrases of
///   CLDR, whose no-break spaces a reader of the file must see;
/// - [source] writes a line break as `\n` and a control character as
///   `\u{7}`, for a default value read from the code of a view.
///
/// ```dart
/// DartStringLiteral.plain.of("it's");  // 'it\'s'
/// DartStringLiteral.visible.of('1\u00A0h'); // '1\u{A0}h'
/// DartStringLiteral.source.of('a\nb'); // 'a\nb'
/// ```
sealed class DartStringLiteral {
  /// A style, for the subclasses.
  const DartStringLiteral();

  /// The style that only escapes `\`, `'` and `$`.
  static const DartStringLiteral plain = PlainStringLiteral();

  /// The style that also writes the invisible characters as escapes.
  static const DartStringLiteral visible = VisibleStringLiteral();

  /// The style that also writes the control characters as escapes.
  static const DartStringLiteral source = SourceStringLiteral();

  /// [text] as a Dart string literal between single quotes.
  String of(String text) {
    final buffer = StringBuffer("'");
    for (final rune in text.runes) {
      if (_escapes[rune] ?? escapeOf(rune) case final escape?) {
        buffer.write(escape);
      } else {
        buffer.writeCharCode(rune);
      }
    }
    buffer.write("'");
    return buffer.toString();
  }

  /// How this style writes [rune], a character other than `\`, `'` and
  /// `$`: its escape, or `null` to write it as it is.
  String? escapeOf(int rune);
}

/// The style of [DartStringLiteral.plain]: every other character as it is.
final class PlainStringLiteral extends DartStringLiteral {
  /// The plain style.
  const PlainStringLiteral();

  @override
  String? escapeOf(int rune) => null;
}

/// The style of [DartStringLiteral.visible]: a character that shows
/// nothing on screen written as its code point in upper case hexadecimal,
/// `\u{200F}`.
final class VisibleStringLiteral extends DartStringLiteral {
  /// The visible style.
  const VisibleStringLiteral();

  @override
  String? escapeOf(int rune) => _isInvisible(rune) ? '\\u{${rune.toRadixString(16).toUpperCase()}}' : null;

  /// Whether [rune] shows nothing on screen: a control character, a
  /// no-break or a zero-width space, a joiner, a direction mark or a byte
  /// order mark.
  static bool _isInvisible(int rune) =>
      rune < _space ||
      (rune >= 0x7F && rune <= 0xA0) ||
      rune == 0xAD ||
      (rune >= 0x200B && rune <= 0x200F) ||
      (rune >= 0x2028 && rune <= 0x202F) ||
      (rune >= 0x2060 && rune <= 0x206F) ||
      rune == 0xFEFF;
}

/// The style of [DartStringLiteral.source]: a line feed as `\n`, a
/// carriage return as `\r`, any other control character as its code point
/// in lower case hexadecimal, `\u{7}`.
final class SourceStringLiteral extends DartStringLiteral {
  /// The source style.
  const SourceStringLiteral();

  @override
  String? escapeOf(int rune) => switch (rune) {
    _lineFeed => r'\n',
    _carriageReturn => r'\r',
    < _space => '\\u{${rune.toRadixString(16)}}',
    _ => null,
  };
}

/// The escape of the characters every style escapes, by code point: `\`,
/// `'` and `$`.
const Map<int, String> _escapes = {0x5C: r'\\', 0x27: r"\'", 0x24: r'\$'};

/// The code point of a line feed.
const int _lineFeed = 0x0A;

/// The code point of a carriage return.
const int _carriageReturn = 0x0D;

/// The first character that is not a control character.
const int _space = 0x20;
