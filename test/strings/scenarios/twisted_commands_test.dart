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

@Timeout(Duration(minutes: 3))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../support/temporary_package.dart';

/// Keys whose groups and ids repeat each other at several places.
const String _repeatedCsv =
    'group;id;en\n'
    'a;a;AA\n'
    'a;b;AB\n'
    'b;a;BA\n'
    'b;b;BB\n'
    'home;home;Home\n'
    'home;home_title;Home title\n'
    'home_title;home;Title home\n';

void main() {
  test('clean removes exactly the unused keys among repeated names', () async {
    // Arrange
    final app = packageWith({
      'assets/strings.csv': _repeatedCsv,
      'lib/main.dart':
          'final ab = S.a.b;\n'
          'final homeTitle = S.home.homeTitle;\n'
          '// final aa = S.a.a;\n'
          '/// Reads [S.home.home].\n'
          "final text = 'S.b.b';\n",
    });

    // Act
    final clean = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--yes'],
      package: app,
    );

    // Assert
    expect(clean.exitCode, 0, reason: '${clean.stderr}');
    expect(
      File(p.join(app, 'assets/strings.csv')).readAsStringSync(),
      'group;id;en\n'
      'a;b;AB\n'
      'home;home_title;Home title\n',
    );
  });

  test('a string read through ?. is kept by clean', () async {
    // Arrange
    final app = packageWith({
      'assets/strings.csv': 'group;id;en\ncommon;next;Next\ncommon;back;Back\n',
      'lib/main.dart': 'final next = S.common?.next;\n',
    });

    // Act
    final clean = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--yes'],
      package: app,
    );

    // Assert
    expect(clean.stdout, contains('S.common.back'));
    expect(
      File(p.join(app, 'assets/strings.csv')).readAsStringSync(),
      'group;id;en\ncommon;next;Next\n',
    );
  });

  test('a CSV file that is not UTF-8 stops with its line and 65', () async {
    // Arrange
    final app = packageWith({});
    File(p.join(app, 'assets/strings.csv'))
      ..createSync(recursive: true)
      ..writeAsBytesSync([
        ...'group;id;fr\ncommon;cafe;Caf'.codeUnits,
        0xE9,
        0x0A,
      ]);

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: app,
    );

    // Assert
    expect(result.exitCode, 65);
    expect(
      result.stderr,
      'assets/strings.csv: Line 2: the file is not UTF-8 text. Save the '
      'spreadsheet as CSV UTF-8.\n',
    );
    expect(Directory(p.join(app, 'lib')).existsSync(), isFalse);
  });

  test('generating twice from repeated names gives the same file', () async {
    // Arrange
    final app = packageWith({'assets/strings.csv': _repeatedCsv});
    final generated = File(p.join(app, 'lib/gen/strings.g.dart'));

    // Act
    await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: app,
    );
    final first = generated.readAsStringSync();
    await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: app,
    );

    // Assert
    expect(generated.readAsStringSync(), first);
  });
}
