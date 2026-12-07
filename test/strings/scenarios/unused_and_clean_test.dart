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

import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../support/temporary_package.dart';

const String _csv =
    'group;id;en\n'
    'common;next;Next\n'
    'common;cancel;Cancel\n'
    'auth;sign_in;Sign in\n'
    'auth;sign_up;Sign up\n'
    'profile;edit;Edit\n';

final StringTable _table = StringTable.parse(_csv);

List<String> _unusedIn(String source) => [
  for (final key in (StringUsages()..addSource(source)).unusedIn(_table))
    '$key',
];

void main() {
  test('a string read through S.group.id is used', () {
    // Arrange
    const source = 'final a = S.common.next; final b = S.auth.signIn.length;';

    // Act
    final unused = _unusedIn(source);

    // Assert
    expect(unused, ['common.cancel', 'auth.signUp', 'profile.edit']);
  });

  test('a group held in a variable counts all of its strings', () {
    // Arrange
    const source = 'void f() { final g = S.auth; print(g.signIn); }';

    // Act
    final unused = _unusedIn(source);

    // Assert
    expect(unused, ['common.next', 'common.cancel', 'profile.edit']);
  });

  test('S.of(context), which only makes a widget rebuild, marks nothing', () {
    // Arrange
    const source =
        'void f(BuildContext context) { S.of(context); '
        'print(S.common.next); }';

    // Act
    final unused = _unusedIn(source);

    // Assert
    expect(unused, [
      'common.cancel',
      'auth.signIn',
      'auth.signUp',
      'profile.edit',
    ]);
  });

  test('a string read through an import prefix is used', () {
    // Arrange
    const source =
        "import 'gen/strings.g.dart' as strings;\n"
        'final a = strings.S.common.next;\n'
        'final b = strings.S.auth;\n';

    // Act
    final unused = _unusedIn(source);

    // Assert
    expect(unused, ['common.cancel', 'profile.edit']);
  });

  test(
    'a string named only in comments, doc references and texts is unused',
    () {
      // Arrange
      const source =
          '// S.common.next\n'
          '/// Shows [S.common.cancel].\n'
          "final a = 'S.profile.edit';\n";

      // Act
      final unused = _unusedIn(source);

      // Assert
      expect(unused, [
        'common.next',
        'common.cancel',
        'auth.signIn',
        'auth.signUp',
        'profile.edit',
      ]);
    },
  );

  test('a string used in the tests only counts with --include-test', () async {
    // Arrange
    final app = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': 'final a = S.common;\nfinal b = S.auth;\n',
      'test/profile_test.dart': 'final c = S.profile.edit;\n',
    });

    // Act
    final without = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv'],
      package: app,
    );
    final withTests = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv', '--include-test'],
      package: app,
    );

    // Assert
    expect(without.stdout, contains('S.profile.edit'));
    expect(withTests.stdout, contains('Every string is used.'));
  });

  test('a string used by another package of a monorepo is unused', () async {
    // Arrange
    final app = packageWith({
      'app/assets/strings.csv': _csv,
      'app/lib/main.dart': 'final a = S.common;\nfinal b = S.auth;\n',
      'feature/lib/profile.dart': 'final c = S.profile.edit;\n',
    });

    // Act
    final result = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv'],
      package: p.join(app, 'app'),
    );

    // Assert
    expect(result.stdout, contains('S.profile.edit'));
  });

  test('clean --dry-run lists the rows and changes nothing', () async {
    // Arrange
    final app = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': 'final a = S.common.next;\n',
    });

    // Act
    final result = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--dry-run', '--yes'],
      package: app,
    );

    // Assert
    expect(result.stdout, contains('4 rows to remove'));
    expect(result.stdout, contains('Dry run: nothing removed.'));
    expect(File(p.join(app, 'assets/strings.csv')).readAsStringSync(), _csv);
  });

  test('clean without a terminal nor --yes removes nothing', () async {
    // Arrange
    final app = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': 'final a = S.common.next;\n',
    });

    // Act
    final result = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv'],
      package: app,
    );

    // Assert
    expect(result.stdout, contains('Nothing removed.'));
    expect(result.stderr, contains('--yes'));
    expect(File(p.join(app, 'assets/strings.csv')).readAsStringSync(), _csv);
  });

  test('clean --yes removes the rows, then finds nothing more', () async {
    // Arrange
    final app = packageWith({
      'assets/strings.csv': '$_csv\n',
      'lib/main.dart': 'final a = S.common.next;\nfinal b = S.auth;\n',
    });
    final csv = File(p.join(app, 'assets/strings.csv'));
    final generated = File(p.join(app, 'lib/gen/strings.g.dart'));

    // Act
    final clean = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--yes'],
      package: app,
    );
    final cleaned = csv.readAsStringSync();
    final firstOutput = generated.readAsStringSync();
    final again = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--yes'],
      package: app,
    );
    final unused = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv'],
      package: app,
    );
    await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: app,
    );

    // Assert
    expect(clean.stdout, contains('Removed 2 rows'));
    expect(
      cleaned,
      'group;id;en\n'
      'common;next;Next\n'
      'auth;sign_in;Sign in\n'
      'auth;sign_up;Sign up\n'
      '\n',
    );
    expect(again.stdout, contains('nothing to clean'));
    expect(unused.stdout, contains('Every string is used.'));
    expect(generated.readAsStringSync(), firstOutput);
  });

  test('clean outside of a package, without lib, is refused', () async {
    // Arrange
    final app = packageWith({'strings.csv': _csv});

    // Act
    final result = await runScript(
      script: 'strings_clean',
      arguments: ['strings.csv', '--yes'],
      package: app,
    );

    // Assert
    expect(result.exitCode, 66);
    expect(result.stderr, contains('lib'));
    expect(File(p.join(app, 'strings.csv')).readAsStringSync(), _csv);
  });

  test('unused on a CSV file with a mistake exits with a data error', () async {
    // Arrange
    final app = packageWith({
      'strings.csv': 'group;id;en\ncommon;next;A\ncommon;next;B\n',
      'lib/main.dart': '',
    });

    // Act
    final result = await runScript(
      script: 'strings_unused',
      arguments: ['strings.csv'],
      package: app,
    );

    // Assert
    expect(result.exitCode, 65);
    expect(result.stderr, contains('Line 3'));
    expect(result.stderr, isNot(contains('Usage:')));
  });

  test('generating twice gives the same file', () async {
    // Arrange
    final app = packageWith({'assets/strings.csv': _csv});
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
