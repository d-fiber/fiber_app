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
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/fake_asset_bundle.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GenAssetJsonFile', () {
    test('gives a JSON object as a map', () async {
      // Arrange
      const file = GenAssetJsonFile('assets/data/settings.json');
      final bundle = FakeAssetBundle.texts({
        file.path: '{"dark": true, "size": 14}',
      });

      // Act
      final json = await file.get(bundle: bundle);

      // Assert
      expect(json.map, {'dark': true, 'size': 14});
      expect(json.path, file.path);
    });

    test('gives a JSON array as a list, after a byte order mark', () async {
      // Arrange
      const file = GenAssetJsonFile('assets/data/products.json');
      final bundle = FakeAssetBundle.texts({
        file.path: '﻿[{"id": 1}, {"id": 2}]',
      });

      // Act
      final json = await file.get(bundle: bundle);

      // Assert
      expect(json.list, [
        {'id': 1},
        {'id': 2},
      ]);
      expect(json, GenAssetJson(file.path, value: json.value));
    });

    test('names the file and the line of invalid JSON', () async {
      // Arrange
      const file = GenAssetJsonFile('assets/data/broken.json');
      final bundle = FakeAssetBundle.texts({file.path: '{\n  "a": 1,\n}'});

      // Act
      final content = file.get(bundle: bundle);

      // Assert
      await expectLater(
        content,
        throwsA(
          isA<GenAssetException>()
              .having(
                (error) => error.code,
                'code',
                GenAssetErrorCode.invalidJson,
              )
              .having((error) => error.path, 'path', file.path)
              .having(
                (error) => error.message,
                'message',
                allOf(
                  startsWith('assets/data/broken.json is not valid JSON: '),
                  contains('(line 3, column 1)'),
                ),
              ),
        ),
      );
    });

    test('names the shape it found when another one is asked', () async {
      // Arrange
      const file = GenAssetJsonFile('assets/data/list.json');
      final bundle = FakeAssetBundle.texts({file.path: '[1, 2]'});
      final json = await file.get(bundle: bundle);

      // Act
      Map<String, Object?> read() => json.map;

      // Assert
      expect(
        read,
        throwsA(
          isA<GenAssetException>()
              .having(
                (error) => error.code,
                'code',
                GenAssetErrorCode.unexpectedJsonShape,
              )
              .having(
                (error) => error.message,
                'message',
                'assets/data/list.json holds an array, not an object.',
              ),
        ),
      );
    });
  });

  group('GenAssetCsvFile', () {
    test('gives the header, the rows and the records', () async {
      // Arrange
      const file = GenAssetCsvFile('assets/data/prices.csv');
      final bundle = FakeAssetBundle.texts({
        file.path: 'name;price\r\ntea;"3,50"\r\ncoffee\r\n',
      });

      // Act
      final csv = await file.get(bundle: bundle);

      // Assert
      expect(csv.header, ['name', 'price']);
      expect(csv.rows, [
        ['tea', '3,50'],
        ['coffee'],
      ]);
      expect(csv.records, [
        {'name': 'tea', 'price': '3,50'},
        {'name': 'coffee', 'price': ''},
      ]);
    });

    test('splits by the delimiter it is given', () async {
      // Arrange
      const file = GenAssetCsvFile(
        'assets/data/codes.tsv',
        delimiter: GenAssetCsvDelimiter.tab,
      );
      final bundle = FakeAssetBundle.texts({file.path: 'a,b\tc\n1,2\t3\n'});

      // Act
      final csv = await file.get(bundle: bundle);

      // Assert
      expect(csv.header, ['a,b', 'c']);
      expect(csv.rows, [
        ['1,2', '3'],
      ]);
    });

    test('gives no header and no row for an empty file', () async {
      // Arrange
      const file = GenAssetCsvFile('assets/data/empty.csv');
      final bundle = FakeAssetBundle.texts({file.path: ''});

      // Act
      final csv = await file.get(bundle: bundle);

      // Assert
      expect(csv.header, isEmpty);
      expect(csv.rows, isEmpty);
    });

    test('names the file and the line of a quote never closed', () async {
      // Arrange
      const file = GenAssetCsvFile('assets/data/broken.csv');
      final bundle = FakeAssetBundle.texts({file.path: 'a,b\n"open,c\n'});

      // Act
      final content = file.get(bundle: bundle);

      // Assert
      await expectLater(
        content,
        throwsA(
          isA<GenAssetException>()
              .having(
                (error) => error.code,
                'code',
                GenAssetErrorCode.invalidCsv,
              )
              .having(
                (error) => error.message,
                'message',
                'assets/data/broken.csv is not valid CSV: A quoted cell is '
                    'never closed (line 2, column 1).',
              ),
        ),
      );
    });
  });

  group('GenAssetTextFile', () {
    test('gives the text and its lines', () async {
      // Arrange
      const file = GenAssetTextFile('assets/legal/terms.md');
      final bundle = FakeAssetBundle.texts({
        file.path: '﻿# Terms\r\nBe nice.\n',
      });

      // Act
      final text = await file.get(bundle: bundle);

      // Assert
      expect(text.text, '# Terms\r\nBe nice.\n');
      expect(text.lines, ['# Terms', 'Be nice.']);
    });

    test('fails when the bundle does not hold the file', () async {
      // Arrange
      const file = GenAssetTextFile('assets/missing.txt');

      // Act
      final content = file.get(bundle: FakeAssetBundle.texts({}));

      // Assert
      await expectLater(content, throwsA(isA<FlutterError>()));
    });
  });

  test('a switch over the content covers every kind of file', () async {
    // Arrange
    final bundle = FakeAssetBundle.texts({
      'a.json': '{}',
      'b.csv': 'x',
      'c.txt': 'hello',
    });
    final files = <GenAssetFile<GenAssetContent>>[
      const GenAssetJsonFile('a.json'),
      const GenAssetCsvFile('b.csv'),
      const GenAssetTextFile('c.txt'),
    ];

    // Act
    final kinds = [
      for (final file in files)
        switch (await file.get(bundle: bundle)) {
          GenAssetJson() => 'json',
          GenAssetCsv() => 'csv',
          GenAssetText() => 'text',
        },
    ];

    // Assert
    expect(kinds, ['json', 'csv', 'text']);
  });

  test('two files of one path are equal', () {
    // Arrange
    const file = GenAssetCsvFile('assets/a.csv');

    // Act
    const same = GenAssetCsvFile('assets/a.csv');

    // Assert
    expect(file, same);
    expect(file, isNot(const GenAssetTextFile('assets/a.csv')));
  });
}
