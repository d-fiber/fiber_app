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

import '../support/refusals.dart';
import 'support/generated_code.dart';

List<String> _textsOf(String csv) =>
    StringTable.parse(csv).groups.single.strings.single.texts;

void main() {
  test('a header written with capitals is refused', () {
    // Arrange
    const csv = 'Group;ID;en\ncommon;next;Next\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<InvalidHeader>(['Line 1', 'group;id'])));
  });

  test('a file whose first row is a string is refused as a header', () {
    // Arrange
    const csv = 'common;next;Next\ncommon;cancel;Cancel\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<InvalidHeader>(['Line 1'])));
  });

  test('a quoted header and quoted keys read like plain ones', () {
    // Arrange
    const csv = '"group";"id";"en"\n" common ";"next";"Next"\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.languages, ['en']);
    expect(table.groups.single.name, 'common');
    expect(table.groups.single.strings.single.id, 'next');
  });

  test('LF, CRLF and CR ends mixed in one file read the same', () {
    // Arrange
    const csv = 'group;id;en\ncommon;a;A\r\ncommon;b;B\rcommon;c;C';

    // Act
    final ids = [
      for (final string in StringTable.parse(csv).groups.single.strings)
        string.id,
    ];

    // Assert
    expect(ids, ['a', 'b', 'c']);
  });

  test('a byte order mark alone is an empty file', () {
    // Arrange
    const csv = '\u{FEFF}';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isA<EmptyCsvFile>()));
  });

  test('blank lines at the end of a CRLF file are skipped', () {
    // Arrange
    const csv = 'group;id;en\r\ncommon;next;Next\r\n\r\n\r\n';

    // Act
    final texts = _textsOf(csv);

    // Assert
    expect(texts, ['Next']);
  });

  test('a quote after a space is plain text, so its ; splits the cell', () {
    // Arrange
    const csv = 'group;id;en\ncommon;next; "Hello; world"\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<TooManyCells>(['Line 2', 'quote'])));
  });

  test('a doubled quote at the end of a quoted cell leaves it open', () {
    // Arrange
    const csv = 'group;id;en\ncommon;next;"Say ""hi""\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<UnclosedQuote>(['Line 2'])));
  });

  test('a cell of triple quotes holds one quoted word', () {
    // Arrange
    const csv = 'group;id;en\ncommon;next;"""Next"""\n';

    // Act
    final texts = _textsOf(csv);

    // Assert
    expect(texts, ['"Next"']);
  });

  test('an empty quoted cell is an empty text, which falls back', () {
    // Arrange
    const csv = 'group;id;en;fr\ncommon;next;"";Suivant\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, containsCode("String get next => 'Suivant';"));
  });

  test('a row with a key and no text gives an empty getter', () {
    // Arrange
    const csv = 'group;id;en;fr\ncommon;next\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, containsCode("String get next => '';"));
  });

  test('a text of spaces only is a text, kept as written', () {
    // Arrange
    const csv = 'group;id;en;fr\ncommon;gap;-; \n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(
      generated,
      containsCode(
        "switch (_language ?? S.current) { Language.fr => ' ', _ => '-' }",
      ),
    );
  });

  test('blank cells after the last language are ignored, filled ones not', () {
    // Arrange
    const blank = 'group;id;en\ncommon;next;Next;;  ;\n';
    const filled = 'group;id;en\ncommon;next;Next;;Suivant\n';

    // Act
    final texts = _textsOf(blank);
    StringTable parseFilled() => StringTable.parse(filled);

    // Assert
    expect(texts, ['Next']);
    expect(parseFilled, throwsA(isRefusal<TooManyCells>(['Line 2'])));
  });

  test('fr and fr-FR are two languages, fr-FR and fr_FR one', () {
    // Arrange
    const twoLanguages = 'group;id;fr;fr-FR\ncommon;next;Suivant;Suivant\n';
    const sameLanguage = 'group;id;fr-FR;fr_FR\ncommon;next;Suivant;Suivant\n';

    // Act
    final languages = StringTable.parse(twoLanguages).languages;
    StringTable parseSame() => StringTable.parse(sameLanguage);

    // Assert
    expect(languages, ['fr', 'fr-FR']);
    expect(
      parseSame,
      throwsA(isRefusal<RepeatedLanguage>(['Line 1', '"fr_FR"'])),
    );
  });

  test('zh-Hant-TW and zh_hant_tw are the same language', () {
    // Arrange
    const csv = 'group;id;zh-Hant-TW;zh_hant_tw\ncommon;next;a;b\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<RepeatedLanguage>(['"zh_hant_tw"'])));
  });

  test('languages named like Dart keywords get language in front', () {
    // Arrange
    const csv = 'group;id;new;for;in;do;tag;int\ncommon;next;a;b;c;d;e;f\n';

    // Act
    final names = [
      for (final language in StringTable.parse(csv).languages)
        language.memberName,
    ];

    // Assert
    expect(names, [
      'languageNew',
      'languageFor',
      'languageIn',
      'languageDo',
      'languageTag',
      'int',
    ]);
  });

  test('control characters in a text are kept in its literal', () {
    // Arrange
    const csv = 'group;id;en\ncommon;bell;"a\u0007b\u0000c"\n';

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, contains("String get bell => 'a\u0007b\u0000c';"));
  });
}
