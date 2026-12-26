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

import 'package:flutter_test/flutter_test.dart';

import '../../../tool/styles/doc_comment.dart';

void main() {
  group('DocComment.summarized', () {
    test('keeps a doc whose first paragraph says the summary, wherever its lines break', () {
      // Arrange
      const written = DocComment(<String>['The exact', 'width.', '', 'Until Fiber draws it, nothing shows.']);

      // Act
      final doc = DocComment.summarized(summary: 'The exact width.', written: written, indent: 2);

      // Assert
      expect(doc.lines, written.lines);
    });

    test('puts a new summary in place of the first paragraph and keeps the rest', () {
      // Arrange
      const written = DocComment(<String>['The old width.', '', '```dart', 'Sizing(width: 4);', '```']);

      // Act
      final doc = DocComment.summarized(summary: 'The exact width.', written: written, indent: 2);

      // Assert
      expect(doc.lines, <String>['The exact width.', '', '```dart', 'Sizing(width: 4);', '```']);
    });

    test('gives a new declaration its summary, then the paragraphs given', () {
      // Act
      final doc = DocComment.summarized(
        summary: 'The exact width.',
        written: null,
        indent: 2,
        rest: <String>['Held by X.'],
      );

      // Assert
      expect(doc.source, '/// The exact width.\n///\n/// Held by X.\n');
    });
  });

  test('wrap breaks a summary at the width of the page, after the indent', () {
    // Arrange
    final words = List<String>.filled(40, 'word').join(' ');

    // Act
    final lines = DocComment.wrap(text: words, indent: 2);

    // Assert
    expect(lines.every((line) => line.length + 2 + 4 <= pageWidth), isTrue);
    expect(lines.join(' '), words);
  });
}
