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

const String _plain =
    'group;id;en;fr\n'
    'common;next;Next;Suivant\n'
    'common;cancel;Cancel;Annuler\n';

List<List<String>> _rowsOf(StringTable table) => [
  for (final group in table.groups)
    for (final string in group.strings)
      [group.name, string.id, ...string.texts],
];

void main() {
  test('an empty file is refused', () {
    // Arrange
    const csv = '';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<EmptyCsvFile>(['empty'])));
  });

  test('a file of blank lines only is refused as empty', () {
    // Arrange
    const csv = '\n  \n\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<EmptyCsvFile>(['empty'])));
  });

  test('a header alone gives a table without strings that generates', () {
    // Arrange
    const csv = 'group;id;en;fr\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.stringCount, 0);
    expect(table.languages, ['en', 'fr']);
    expect(generatedOf(csv), contains('enum Language'));
  });

  test('a header without group and id is refused', () {
    // Arrange
    const csv = 'key;en;fr\ncommon.next;Next;Suivant\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<InvalidHeader>(['group;id'])));
  });

  test('a header without language is refused', () {
    // Arrange
    const csv = 'group;id\ncommon;next\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<InvalidHeader>(['at least one language'])));
  });

  test('a row with more filled cells than languages is refused', () {
    // Arrange
    const csv =
        'group;id;en;fr\n'
        'common;next;Next;Suivant\n'
        'common;title;Hello; world;Bonjour\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<TooManyCells>(['Line 3', '5 cells', '4'])));
  });

  test('a row with missing cells has empty texts', () {
    // Arrange
    const csv = 'group;id;en;fr\ncommon;next;Next\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), [
      ['common', 'next', 'Next', ''],
    ]);
  });

  test('a trailing separator on the header and the rows is ignored', () {
    // Arrange
    const csv =
        'group;id;en;fr;\n'
        'common;next;Next;Suivant;\n'
        'common;cancel;Cancel;Annuler;;\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.languages, ['en', 'fr']);
    expect(_rowsOf(table), _rowsOf(StringTable.parse(_plain)));
  });

  test('an empty language column between two others is refused', () {
    // Arrange
    const csv = 'group;id;en;;fr\ncommon;next;Next;;Suivant\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<EmptyLanguage>(['empty'])));
  });

  test('blank lines and rows of empty cells are skipped', () {
    // Arrange
    const csv =
        'group;id;en;fr\n'
        '\n'
        'common;next;Next;Suivant\n'
        '   \n'
        ';;;\n'
        'common;cancel;Cancel;Annuler\n'
        '\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), _rowsOf(StringTable.parse(_plain)));
  });

  test('a byte order mark before the header is ignored', () {
    // Arrange
    const csv = '﻿$_plain';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), _rowsOf(StringTable.parse(_plain)));
  });

  test('CRLF line ends read like LF', () {
    // Arrange
    final csv = _plain.replaceAll('\n', '\r\n');

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), _rowsOf(StringTable.parse(_plain)));
  });

  test('CR-only line ends, as old Mac files have, read like LF', () {
    // Arrange
    final csv = _plain.replaceAll('\n', '\r');

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.languages, ['en', 'fr']);
    expect(_rowsOf(table), _rowsOf(StringTable.parse(_plain)));
  });

  test('a quoted cell keeps ;, line breaks and doubled quotes', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'common;tip;"One; two\n'
        'three ""four"""\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), [
      ['common', 'tip', 'One; two\nthree "four"'],
    ]);
  });

  test('a CRLF inside a quoted cell becomes one line feed', () {
    // Arrange
    const csv = 'group;id;en\r\ncommon;tip;"One\r\nTwo"\r\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), [
      ['common', 'tip', 'One\nTwo'],
    ]);
  });

  test('an unterminated quote is refused with the row it opens on', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'common;next;Next\n'
        'common;tip;"Never closed\n'
        'common;cancel;Cancel\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<UnclosedQuote>(['Line 3', 'quote'])));
  });

  test('a quote inside an unquoted cell is kept as it is', () {
    // Arrange
    const csv = 'group;id;en\ncommon;say;Say "hi" to 5" screens\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(_rowsOf(table), [
      ['common', 'say', 'Say "hi" to 5" screens'],
    ]);
  });

  test('text after the closing quote of a cell is refused', () {
    // Arrange
    const csv = 'group;id;en\ncommon;say;"Hi" there\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(
      parse,
      throwsA(isRefusal<TextAfterClosingQuote>(['Line 2', 'quote'])),
    );
  });

  test('spaces around the group and the id are trimmed, texts are kept', () {
    // Arrange
    const csv = 'group ; id ; en\n common ; next ; Next \n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.languages, ['en']);
    expect(_rowsOf(table), [
      ['common', 'next', ' Next '],
    ]);
  });

  test('a comma separated file is refused with a hint about ;', () {
    // Arrange
    const csv = 'group,id,en,fr\ncommon,next,Next,Suivant\n';

    // Act
    StringTable parse() => StringTable.parse(csv);

    // Assert
    expect(parse, throwsA(isRefusal<InvalidHeader>(['separated by ;'])));
  });

  test('a very long cell is kept whole', () {
    // Arrange
    final text = 'a' * 200000;
    final csv = 'group;id;en\ncommon;long;$text\n';

    // Act
    final table = StringTable.parse(csv);

    // Assert
    expect(table.groups.single.strings.single.texts.single, text);
    expect(generatedOf(csv), contains(text));
  });

  test('removing rows keeps every other character, CR-only ends too', () {
    // Arrange
    final csv = _plain.replaceAll('\n', '\r');
    final next = parseCsvRows(csv)[1];

    // Act
    final cleaned = withoutRows(csv: csv, rows: [next]);

    // Assert
    expect(cleaned, 'group;id;en;fr\rcommon;cancel;Cancel;Annuler\r');
  });
}
