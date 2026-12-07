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

@Timeout(Duration(minutes: 5))
library;

import 'dart:io';

import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../support/temporary_package.dart';

const int _rowCount = 10000;

/// [_rowCount] strings in 100 groups and three languages.
String _bigCsv() {
  final buffer = StringBuffer('group;id;en;fr;de\n');
  for (var index = 0; index < _rowCount; index++) {
    buffer.writeln(
      'group${index ~/ 100};id$index;Text $index;Texte $index;Text $index',
    );
  }
  return buffer.toString();
}

/// The code of an app that reads every even string.
String _bigApp() {
  final buffer = StringBuffer();
  for (var index = 0; index < _rowCount; index += 2) {
    buffer.writeln('final v$index = S.group${index ~/ 100}.id$index;');
  }
  return buffer.toString();
}

void main() {
  test('10,000 rows parse and generate in a few seconds', () {
    // Arrange
    final csv = _bigCsv();
    final watch = Stopwatch()..start();

    // Act
    final table = StringTable.parse(csv);
    final parsed = watch.elapsedMilliseconds;
    final generated = writeStrings(table: table, csvPath: 'strings.csv');
    final written = watch.elapsedMilliseconds - parsed;
    stdout.writeln('10,000 rows: parse $parsed ms, generate $written ms');

    // Assert
    expect(table.stringCount, _rowCount);
    expect(generated, contains('String get id9999 => switch'));
    expect(watch.elapsed, lessThan(const Duration(seconds: 30)));
  });

  test('10,000 rows go through unused and clean', () async {
    // Arrange
    final app = packageWith({
      'strings.csv': _bigCsv(),
      'lib/main.dart': _bigApp(),
    });
    final watch = Stopwatch()..start();

    // Act
    final unused = await runScript(
      script: 'strings_unused',
      arguments: ['strings.csv'],
      package: app,
    );
    final unusedTime = watch.elapsedMilliseconds;
    final clean = await runScript(
      script: 'strings_clean',
      arguments: ['strings.csv', '--yes'],
      package: app,
    );
    final cleanTime = watch.elapsedMilliseconds - unusedTime;
    stdout.writeln('10,000 rows: unused $unusedTime ms, clean $cleanTime ms');

    // Assert
    expect(unused.stdout, contains('5000 unused strings'));
    expect(clean.stdout, contains('Removed 5000 rows'));
    expect(
      StringTable.parse(File(p.join(app, 'strings.csv')).readAsStringSync())
          .stringCount,
      5000,
    );
  });
}
