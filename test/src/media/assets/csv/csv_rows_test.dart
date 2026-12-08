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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/src/media/assets/csv/csv_rows.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('splits lines and cells', () {
    // Arrange
    const text = 'name,price\ntea,3\ncoffee,4\n';

    // Act
    final rows = csvRowsOf(text: text, delimiter: GenAssetCsvDelimiter.comma);

    // Assert
    expect(rows, [
      ['name', 'price'],
      ['tea', '3'],
      ['coffee', '4'],
    ]);
  });

  test('keeps a delimiter, a line break and a doubled quote in quotes', () {
    // Arrange
    const text = '"tea, green","line\none","say ""hi"""\n';

    // Act
    final rows = csvRowsOf(text: text, delimiter: GenAssetCsvDelimiter.comma);

    // Assert
    expect(rows, [
      ['tea, green', 'line\none', 'say "hi"'],
    ]);
  });

  test('reads CRLF and CR line ends, and skips empty lines', () {
    // Arrange
    const text = 'a;b\r\n\r\nc;d\re;f';

    // Act
    final rows = csvRowsOf(
      text: text,
      delimiter: GenAssetCsvDelimiter.semicolon,
    );

    // Assert
    expect(rows, [
      ['a', 'b'],
      ['c', 'd'],
      ['e', 'f'],
    ]);
  });

  test('skips a byte order mark and keeps empty cells', () {
    // Arrange
    const text = '﻿a,,c\n,\n';

    // Act
    final rows = csvRowsOf(text: text, delimiter: GenAssetCsvDelimiter.comma);

    // Assert
    expect(rows, [
      ['a', '', 'c'],
      ['', ''],
    ]);
  });

  test('keeps a quote inside a cell that does not start with one', () {
    // Arrange
    const text = 'a 5" screen,"",x';

    // Act
    final rows = csvRowsOf(text: text, delimiter: GenAssetCsvDelimiter.comma);

    // Assert
    expect(rows, [
      ['a 5" screen', '', 'x'],
    ]);
  });

  test('gives no row for an empty text', () {
    // Act
    final rows = csvRowsOf(text: '', delimiter: GenAssetCsvDelimiter.comma);

    // Assert
    expect(rows, isEmpty);
  });

  test('throws a FormatException on a quoted cell never closed', () {
    // Arrange
    const text = 'a,b\n"open,c\n';

    // Act
    List<List<String>> read() =>
        csvRowsOf(text: text, delimiter: GenAssetCsvDelimiter.comma);

    // Assert
    expect(
      read,
      throwsA(
        isA<FormatException>().having((error) => error.offset, 'offset', 4),
      ),
    );
  });

  test('finds the delimiter the first line uses most, out of quotes', () {
    // Arrange
    const semicolons = 'name;price\ntea;3,50,1';
    const quotedSemicolons = '"a;b;c",d,e\n';
    const tabs = 'a\tb\tc';

    // Act
    final found = [
      GenAssetCsvDelimiter.of(semicolons),
      GenAssetCsvDelimiter.of(quotedSemicolons),
      GenAssetCsvDelimiter.of(tabs),
      GenAssetCsvDelimiter.of('single column'),
    ];

    // Assert
    expect(found, [
      GenAssetCsvDelimiter.semicolon,
      GenAssetCsvDelimiter.comma,
      GenAssetCsvDelimiter.tab,
      GenAssetCsvDelimiter.comma,
    ]);
  });
}
