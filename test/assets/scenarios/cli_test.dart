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

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../support/sdk_tools.dart';
import 'scenario_project.dart';

/// Runs the `dart` of the SDK that runs the tests with [arguments] in
/// [folder].
Future<ProcessResult> _runDart({
  required List<String> arguments,
  required String folder,
}) => Process.run(dartTool, arguments, workingDirectory: folder);

/// An app that depends on fiber_app by path, its packages fetched, holding
/// [files] with their texts.
Future<ScenarioProject> _appWithAssets(Map<String, String> files) async {
  final fiberApp = Directory.current.path;
  final app = ScenarioProject.create()
    ..write(
      file: 'pubspec.yaml',
      text:
          'name: shop\nenvironment:\n  sdk: ">=3.13.0 <4.0.0"\n'
          'dependencies:\n  fiber_app:\n    path: $fiberApp\n',
    )
    ..writeAll(files);
  final get = await _runDart(
    arguments: ['pub', 'get', '--offline'],
    folder: app.path,
  );
  expect(get.exitCode, 0, reason: '${get.stdout}${get.stderr}');
  return app;
}

void main() {
  test('dart run fiber_app:assets writes the file and the pubspec', () async {
    // Arrange
    final app = await _appWithAssets({'assets/images/logo.png': ''});

    // Act
    final result = await _runDart(
      arguments: ['run', 'fiber_app:assets'],
      folder: app.path,
    );

    // Assert
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(result.stdout, contains('Wrote 1 assets to lib/gen/assets.g.dart'));
    expect(app.read('pubspec.yaml'), endsWith('    - assets/images/\n'));
  });

  test(
    'dart run fiber_app:assets_clean without a terminal deletes nothing',
    () async {
      // Arrange
      final app = await _appWithAssets({
        'assets/old.png': '',
        'lib/main.dart': '',
      });

      // Act
      final result = await _runDart(
        arguments: ['run', 'fiber_app:assets_clean'],
        folder: app.path,
      );

      // Assert
      expect(result.exitCode, 0);
      expect(
        result.stderr,
        contains('No terminal to confirm: run again with --yes.'),
      );
      expect(app.exists('assets/old.png'), isTrue);
    },
  );

  test('dart run fiber_app:assets_unused --fail exits with 1', () async {
    // Arrange
    final app = await _appWithAssets({
      'assets/old.png': '',
      'lib/main.dart': '',
    });

    // Act
    final result = await _runDart(
      arguments: ['run', 'fiber_app:assets_unused', '--fail'],
      folder: app.path,
    );

    // Assert
    expect(result.exitCode, 1);
    expect(result.stdout, contains('assets/old.png'));
  });

  test(
    'a name collision exits with 65 and a message, no stack trace',
    () async {
      // Arrange
      final app = await _appWithAssets({
        'assets/logo_dark.png': '',
        'assets/logo-dark.png': '',
      });

      // Act
      final result = await _runDart(
        arguments: ['run', 'fiber_app:assets'],
        folder: app.path,
      );

      // Assert
      expect(result.exitCode, 65);
      expect(result.stderr, contains('rename one of them'));
      expect(result.stderr, isNot(contains('Unhandled exception')));
    },
  );

  test('a read-only generated file exits with 73 and a message', () async {
    // Arrange
    final app = await _appWithAssets({
      'assets/logo.png': '',
      'lib/gen/assets.g.dart': '',
    });
    Process.runSync('chmod', [
      '444',
      p.join(app.path, 'lib/gen/assets.g.dart'),
    ]);

    // Act
    final result = await _runDart(
      arguments: ['run', 'fiber_app:assets'],
      folder: app.path,
    );

    // Assert
    expect(result.exitCode, 73);
    expect(result.stderr, contains('Cannot write lib/gen/assets.g.dart'));
    expect(result.stderr, isNot(contains('Unhandled exception')));
  }, skip: Platform.isWindows ? 'chmod is not available' : false);

  test('from a sub-folder, it names the root and writes nothing', () async {
    // Arrange
    final app = await _appWithAssets({
      'assets/logo.png': '',
      'lib/assets/x.png': '',
    });

    // Act
    final result = await _runDart(
      arguments: ['run', 'fiber_app:assets'],
      folder: p.join(app.path, 'lib'),
    );

    // Assert
    expect(result.exitCode, 66);
    expect(result.stderr, contains('run the command from the root of the app'));
    expect(app.exists('lib/lib'), isFalse);
    expect(
      app.read('pubspec.yaml'),
      isNot(contains(RegExp('^flutter:', multiLine: true))),
    );
  });
}
