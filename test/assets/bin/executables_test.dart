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

import '../../support/sdk_tools.dart';
import '../support/temporary_app.dart';

void main() {
  test('generate writes the accessors and declares the folder', () async {
    // Arrange
    final app = appWith(['assets/images/logo.png']);
    File(p.join(app, 'pubspec.yaml')).writeAsStringSync('name: shop\n');

    // Act
    final result = await _runBin(script: 'assets', arguments: [], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Wrote 1 assets to lib/gen/assets.g.dart'));
    expect(result.stdout, contains('Added to pubspec.yaml:'));
    expect(
      File(p.join(app, 'lib/gen/assets.g.dart')).readAsStringSync(),
      contains('logo'),
    );
  });

  test('a wrong option prints the usage line of assets', () async {
    // Arrange
    final app = appWith(['assets/images/logo.png']);

    // Act
    final result = await _runBin(
      script: 'assets',
      arguments: ['--unknown'],
      app: app,
    );

    // Assert
    expect(result.exitCode, 64);
    expect(result.stderr, contains('Usage: dart run fiber_app:assets'));
  });

  test(
    'unused lists an asset the code never names, and --fail fails',
    () async {
      // Arrange
      final app = appWith(['assets/images/logo.png', 'lib/main.dart']);

      // Act
      final result = await _runBin(
        script: 'assets_unused',
        arguments: ['--fail'],
        app: app,
      );

      // Assert
      expect(result.exitCode, 1);
      expect(result.stdout, contains('1 unused assets:'));
      expect(result.stdout, contains('assets/images/logo.png'));
    },
  );

  test('clean with --dry-run deletes nothing', () async {
    // Arrange
    final app = appWith(['assets/images/logo.png', 'lib/main.dart']);
    File(p.join(app, 'pubspec.yaml')).writeAsStringSync('name: shop\n');

    // Act
    final result = await _runBin(
      script: 'assets_clean',
      arguments: ['--dry-run', '--yes'],
      app: app,
    );

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Dry run: nothing deleted.'));
    expect(File(p.join(app, 'assets/images/logo.png')).existsSync(), isTrue);
  });

  test('clean with --yes deletes the unused asset', () async {
    // Arrange
    final app = appWith(['assets/images/logo.png', 'lib/main.dart']);
    File(p.join(app, 'pubspec.yaml')).writeAsStringSync('name: shop\n');

    // Act
    final result = await _runBin(
      script: 'assets_clean',
      arguments: ['--yes'],
      app: app,
    );

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Deleted 1 files'));
    expect(File(p.join(app, 'assets/images/logo.png')).existsSync(), isFalse);
  });

  test('generate stops on a folder named like a group of files', () async {
    // Arrange
    final app = appWith([
      'assets/images/logo/mark.png',
      'assets/images/logo.png',
      'assets/images/logo.svg',
    ]);
    File(p.join(app, 'pubspec.yaml')).writeAsStringSync('name: shop\n');

    // Act
    final result = await _runBin(script: 'assets', arguments: [], app: app);

    // Assert
    expect(result.exitCode, 65);
    expect(result.stderr, contains('The folder assets/images/logo/ and'));
    expect(File(p.join(app, 'lib/gen/assets.g.dart')).existsSync(), isFalse);
  });

  test('clean turns a group left with one file into a plain getter', () async {
    // Arrange
    final app = appWith([
      'assets/images/logo.png',
      'assets/images/logo.svg',
      'lib/main.dart',
    ]);
    File(p.join(app, 'pubspec.yaml')).writeAsStringSync('name: shop\n');
    File(p.join(app, 'lib/main.dart'))
        .writeAsStringSync('final logo = Assets.images.logo.png;\n');

    // Act
    final result = await _runBin(
      script: 'assets_clean',
      arguments: ['--yes'],
      app: app,
    );

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Assets.images.logo.png becomes'));
    expect(File(p.join(app, 'assets/images/logo.svg')).existsSync(), isFalse);
    expect(
      File(p.join(app, 'lib/main.dart')).readAsStringSync(),
      'final logo = Assets.images.logo;\n',
    );
    expect(
      File(p.join(app, 'lib/gen/assets.g.dart')).readAsStringSync(),
      contains(
        "GenAssetImage get logo => const GenAssetImage('assets/images/logo.png');",
      ),
    );
  });
}

/// Runs the script [script] of `bin/` with [arguments] in the folder [app],
/// as `dart run fiber_app:<script>` would, and waits for it to end.
Future<ProcessResult> _runBin({
  required String script,
  required List<String> arguments,
  required String app,
}) => Process.run(dartTool, [
  '--packages=${File('.dart_tool/package_config.json').absolute.path}',
  File('bin/$script.dart').absolute.path,
  ...arguments,
], workingDirectory: app);
