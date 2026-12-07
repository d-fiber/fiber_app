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

import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/generated_code.dart';
import 'support/tricky_texts.dart';

/// The texts of the only language of [table], by `group.id`.
Map<String, String> _textsOf(StringTable table) => {
  for (final group in table.groups)
    for (final string in group.strings)
      '${group.name}.${string.id}': string.texts.single,
};

void main() {
  test('every tricky text is read back as written', () {
    // Arrange
    final csv = trickyCsv();

    // Act
    final texts = _textsOf(StringTable.parse(csv));

    // Assert
    expect(texts, {
      for (final MapEntry(key: id, value: text) in trickyTexts.entries)
        'content.$id': text,
    });
  });

  test(r'a $ and a backslash are escaped in the generated literal', () {
    // Arrange
    final csv = trickyCsv();

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(
      generated,
      containsCode(r"String get dollar => 'Price: \$price or \${total} \$';"),
    );
    expect(generated, contains(r"'C:\\Users\\new\\table \\n is not"));
  });

  test('a line break in a text stays out of the doc comment', () {
    // Arrange
    final csv = trickyCsv();

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, contains('/// First line Second line\n'));
    expect(generated, contains(r"'First line\nSecond line\n'"));
  });

  test('braces are plain text: no placeholder is filled', () {
    // Arrange
    final csv = trickyCsv();

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, contains("'Hello {name}, you have {count} messages'"));
  });
}
