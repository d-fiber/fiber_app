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

import '../support/bin_runner.dart';

const String _csv =
    'group;id;en;fr\n'
    'common;next;Next;Suivant\n'
    'common;cancel;Cancel;Annuler\n';

const String _code = 'final label = S.common.next;\n';

void main() {
  test('assets writes the accessors of the assets package and declares the folder', () async {
    // Arrange
    final app = appWith({'assets/images/logo.png': '', 'pubspec.yaml': 'name: shop\n'});

    // Act
    final result = await runBin(script: 'assets', arguments: [], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Wrote 1 assets to lib/gen/app/assets.g.dart'));
    expect(File(p.join(app, 'lib/gen/app/assets.g.dart')).existsSync(), isTrue);
  });

  test('assets_unused lists the asset the code never names', () async {
    // Arrange
    final app = appWith({'assets/images/logo.png': '', 'lib/main.dart': ''});

    // Act
    final result = await runBin(script: 'assets_unused', arguments: ['--fail'], app: app);

    // Assert
    expect(result.exitCode, 1);
    expect(result.stdout, contains('assets/images/logo.png'));
  });

  test('assets_clean with --dry-run deletes nothing', () async {
    // Arrange
    final app = appWith({'assets/images/logo.png': '', 'lib/main.dart': '', 'pubspec.yaml': 'name: shop\n'});

    // Act
    final result = await runBin(script: 'assets_clean', arguments: ['--dry-run'], app: app);

    // Assert
    expect(result.stdout, contains('Dry run: nothing deleted.'));
    expect(File(p.join(app, 'assets/images/logo.png')).existsSync(), isTrue);
  });

  test('strings writes the getters of the strings package', () async {
    // Arrange
    final app = appWith({'lib/src/common/strings/strings.csv': _csv});

    // Act
    final result = await runBin(script: 'strings', arguments: ['lib/src/common/strings/strings.csv'], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(File(p.join(app, 'lib/gen/app/strings.g.dart')).existsSync(), isTrue);
  });

  test('strings stops on the CSV file at the former place of an app', () async {
    // Arrange
    final app = appWith({'lib/src/common/strings.csv': _csv});

    // Act
    final result = await runBin(script: 'strings', arguments: ['lib/src/common/strings/strings.csv'], app: app);

    // Assert
    expect(result.exitCode, 66);
    expect(result.stderr, contains('git mv lib/src/common/strings.csv lib/src/common/strings/strings.csv'));
    expect(File(p.join(app, 'lib/gen/app/strings.g.dart')).existsSync(), isFalse);
  });

  test('strings_unused lists the string the code never reaches', () async {
    // Arrange
    final app = appWith({'lib/src/common/strings/strings.csv': _csv, 'lib/main.dart': _code});

    // Act
    final result = await runBin(script: 'strings_unused', arguments: ['lib/src/common/strings/strings.csv'], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('common.cancel'));
  });

  test('strings_clean with --dry-run removes nothing', () async {
    // Arrange
    final app = appWith({'lib/src/common/strings/strings.csv': _csv, 'lib/main.dart': _code});

    // Act
    final result = await runBin(
      script: 'strings_clean',
      arguments: ['lib/src/common/strings/strings.csv', '--dry-run'],
      app: app,
    );

    // Assert
    expect(result.stdout, contains('Dry run: nothing removed.'));
    expect(File(p.join(app, 'lib/src/common/strings/strings.csv')).readAsStringSync(), _csv);
  });

  const wrongCommandLines = <String, List<String>>{
    'assets': ['--unknown'],
    'assets_unused': ['--unknown'],
    'assets_clean': ['--unknown'],
    'strings': [],
    'strings_unused': ['--unknown'],
    'strings_clean': ['--unknown'],
    'code_unused': ['--dry-run'],
    'code_clean': ['--fail'],
  };
  for (final MapEntry(key: script, value: arguments) in wrongCommandLines.entries) {
    test('a wrong command line of $script names fiber_app:$script', () async {
      // Arrange
      final app = appWith({'lib/src/common/strings/strings.csv': _csv});

      // Act
      final result = await runBin(script: script, arguments: arguments, app: app);

      // Assert
      expect(result.exitCode, 64);
      expect(result.stderr, contains('Usage: dart run fiber_app:$script '));
    });
  }

  for (final script in ['build', 'watch']) {
    test('$script is the $script command of build_runner', () async {
      // Arrange
      final app = appWith({});

      // Act
      final result = await runBin(script: script, arguments: ['--help'], app: app);

      // Assert
      expect(result.exitCode, 0);
      expect(result.stdout, contains('Usage: build_runner $script '));
    });
  }

  test('build writes the strings of the app before it runs build_runner', () async {
    // Arrange
    final app = appWith({'lib/src/common/strings/strings.csv': _csv});

    // Act
    final result = await runBin(script: 'build', arguments: ['--help'], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('lib/gen/app/strings.g.dart'));
    expect(File(p.join(app, 'lib/gen/app/strings.g.dart')).existsSync(), isTrue);
  });

  test('theme_unused reads an app whose theme every file reads', () async {
    // Arrange
    final app = appWith({'lib/main.dart': 'void main() {}\n', 'pubspec.yaml': 'name: shop\n'});

    // Act
    final result = await runBin(script: 'theme_unused', arguments: ['--fail'], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Every value of the theme is read.'));
  });

  test('theme_clean refuses a flag it does not know', () async {
    // Arrange
    final app = appWith({'lib/main.dart': 'void main() {}\n', 'pubspec.yaml': 'name: shop\n'});

    // Act
    final result = await runBin(script: 'theme_clean', arguments: ['--fail'], app: app);

    // Assert
    expect(result.exitCode, 64);
    expect(result.stderr, contains('Usage: dart run fiber_app:theme_clean [--include-test] [--dry-run] [--yes]'));
  });
  test('theme_clean refuses an app whose theme is generated in lib/gen/theme, and removes nothing', () async {
    // Arrange
    const theme = '// GENERATED CODE - DO NOT MODIFY BY HAND\n';
    final app = appWith({
      'lib/main.dart': 'void main() {}\n',
      'lib/gen/theme/theme.g.dart': theme,
      'pubspec.yaml': 'name: shop\n',
    });

    // Act
    final result = await runBin(script: 'theme_clean', arguments: ['--yes'], app: app);

    // Assert
    expect(result.exitCode, 64);
    expect(result.stderr, contains('remove them in fiber forge'));
    expect(File(p.join(app, 'lib/gen/theme/theme.g.dart')).readAsStringSync(), theme);
  });
  test('theme_clean refuses an app whose theme fiber forge writes, and removes nothing', () async {
    // Arrange
    const theme =
        '// GENERATED CODE - DO NOT MODIFY BY HAND\n'
        '// Generated by fiber forge from shop.forge: run\n'
        '// fiber forge\n';
    final app = appWith({
      'lib/main.dart': 'void main() {}\n',
      'lib/src/common/theme/theme.dart': theme,
      'pubspec.yaml': 'name: shop\n',
    });

    // Act
    final result = await runBin(script: 'theme_clean', arguments: ['--yes'], app: app);

    // Assert
    expect(result.exitCode, 64);
    expect(result.stderr, contains('remove them in fiber forge'));
    expect(File(p.join(app, 'lib/src/common/theme/theme.dart')).readAsStringSync(), theme);
  });
}
