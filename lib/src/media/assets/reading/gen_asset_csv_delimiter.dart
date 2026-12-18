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

/// The character between two cells of a CSV file.
///
/// A CSV written by a spreadsheet uses `,` or, in the languages whose
/// decimal separator is a comma, `;`. A `.tsv` file uses a tab. When a
/// `GenAssetCsvFile` is not told which one, it picks the one its first line
/// uses most:
///
/// ```dart
/// GenAssetCsvDelimiter.of('name;price\ntea;3,50'); // semicolon
/// ```
enum GenAssetCsvDelimiter {
  /// A comma, `,`: the default.
  comma(','),

  /// A semicolon, `;`.
  semicolon(';'),

  /// A tab, as in a `.tsv` file.
  tab('\t');

  /// The character itself.
  final String character;

  const GenAssetCsvDelimiter(this.character);

  /// The delimiter the first line of [text] uses most, out of quotes, or
  /// [comma] when it uses none.
  static GenAssetCsvDelimiter of(String text) {
    final line = _unquotedFirstLine(text);
    var best = comma;
    var bestCount = 0;
    for (final delimiter in values) {
      final count = delimiter.character.allMatches(line).length;
      if (count > bestCount) {
        best = delimiter;
        bestCount = count;
      }
    }
    return best;
  }

  /// The characters of the first line of [text] that stand out of quotes,
  /// the only ones that may separate two cells.
  static String _unquotedFirstLine(String text) {
    final line = StringBuffer();
    var isQuoted = false;
    for (final character in text.split('')) {
      if (character == '"') {
        isQuoted = !isQuoted;
      } else if (!isQuoted) {
        if (character == '\n' || character == '\r') break;
        line.write(character);
      }
    }
    return line.toString();
  }
}
