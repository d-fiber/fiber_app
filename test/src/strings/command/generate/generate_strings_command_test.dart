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

@Timeout(Duration(minutes: 2))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../../strings/support/temporary_package.dart';

const String _csv =
    'group;id;en;fr\n'
    'common;next;Next;Suivant\n'
    'common;cancel;Cancel;Annuler\n';

void main() {
  test('writes the getters of the CSV file', () async {
    // Arrange
    final package = packageWith({'assets/strings.csv': _csv});

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 0);
    expect(
      result.stdout,
      contains(
        'Wrote 2 strings in 1 groups and 2 languages to '
        'lib/gen/strings.g.dart',
      ),
    );
    expect(
      File(p.join(package, 'lib/gen/strings.g.dart')).existsSync(),
      isTrue,
    );
  });

  test('without a CSV file prints why and its usage line', () async {
    // Arrange
    final package = packageWith({});

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: [],
      package: package,
    );

    // Assert
    expect(result.exitCode, 64);
    expect(
      result.stderr,
      'Give the CSV file of the strings.\n'
      'Usage: dart run fiber_app:strings <strings.csv> [--output <file.dart>]\n',
    );
  });

  test('refuses an option of another command and writes nothing', () async {
    // Arrange
    final package = packageWith({'assets/strings.csv': _csv});

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv', '--include-test'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 64);
    expect(result.stderr, contains('Unknown option: --include-test.'));
    expect(Directory(p.join(package, 'lib')).existsSync(), isFalse);
  });

  test('a CSV file it cannot read exits with 66', () async {
    // Arrange
    final package = packageWith({});

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: ['missing.csv'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 66);
    expect(result.stderr, startsWith('Cannot read missing.csv: '));
  });

  test(
    'implements TaggedLanguage when the package depends on fiber_app',
    () async {
      // Arrange
      final package = packageWith({
        'pubspec.yaml':
            'name: shop\n'
            'dependencies:\n'
            '  fiber_app:\n'
            '    path: ../fiber_app\n'
            'dev_dependencies:\n'
            '  fiber_format: any\n',
        'assets/strings.csv': _csv,
      });

      // Act
      final result = await runScript(
        script: 'strings',
        arguments: ['assets/strings.csv'],
        package: package,
      );

      // Assert
      final code = File(p.join(package, 'lib/gen/strings.g.dart'))
          .readAsStringSync();
      expect(result.exitCode, 0, reason: '${result.stderr}');
      expect(
        code,
        contains(
          "import 'package:fiber_app/fiber_app.dart' show Currency, Format, TaggedLanguage;",
        ),
      );
      expect(code, contains('enum Language implements TaggedLanguage {'));
    },
  );

  test('implements nothing when the package sees no format', () async {
    // Arrange
    final package = packageWith({
      'pubspec.yaml':
          'name: shop\n'
          'dependencies:\n'
          '  flutter:\n'
          '    sdk: flutter\n'
          'dev_dependencies:\n'
          '  fiber_format: any\n',
      'assets/strings.csv': _csv,
    });

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: package,
    );

    // Assert
    final code = File(p.join(package, 'lib/gen/strings.g.dart'))
        .readAsStringSync();
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(code, contains('enum Language {'));
    expect(code, isNot(contains('TaggedLanguage')));
  });

  test('reads the pubspec above an output in a subfolder', () async {
    // Arrange
    final package = packageWith({
      'pubspec.yaml': 'name: shop\ndependencies:\n  fiber_format: any\n',
      'assets/strings.csv': _csv,
    });

    // Act
    final result = await runScript(
      script: 'strings',
      arguments: [
        'assets/strings.csv',
        '--output',
        'lib/src/deep/strings.g.dart',
      ],
      package: package,
    );

    // Assert
    final code = File(p.join(package, 'lib/src/deep/strings.g.dart'))
        .readAsStringSync();
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(
      code,
      contains(
        "import 'package:fiber_format/format.dart' show Currency, Format, TaggedLanguage;",
      ),
    );
  });
}
