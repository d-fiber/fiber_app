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
    final counts = <GenAssetCsvDelimiter, int>{
      for (final delimiter in values) delimiter: 0,
    };
    var isQuoted = false;
    for (var index = 0; index < text.length; index++) {
      final character = text[index];
      if (character == '"') isQuoted = !isQuoted;
      if (!isQuoted && (character == '\n' || character == '\r')) break;
      if (isQuoted) continue;
      for (final delimiter in values) {
        if (delimiter.character == character) {
          counts[delimiter] = (counts[delimiter] ?? 0) + 1;
        }
      }
    }
    var best = comma;
    for (final delimiter in values) {
      if ((counts[delimiter] ?? 0) > (counts[best] ?? 0)) best = delimiter;
    }
    return best;
  }
}
