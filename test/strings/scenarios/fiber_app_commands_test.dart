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

import '../../support/sdk_tools.dart' show dartTool;
import '../support/temporary_package.dart';
import 'support/flutter_app.dart';

const String _csv =
    'group;id;en;fr\n'
    'common;next;Next;Suivant\n'
    'common;cancel;Cancel;Annuler\n';

/// The folder of the fiber_app package of the monorepo, `fiber/app`, found
/// in the first folder above the package that holds it, whatever the depth
/// of the package.
final String _fiberApp = _fiberAppAbove(p.absolute(Directory.current.path));

String _fiberAppAbove(String folder) {
  final candidate = p.join(folder, 'fiber', 'app');
  if (File(p.join(candidate, 'pubspec.yaml')).existsSync()) return candidate;
  final parent = p.dirname(folder);
  if (parent == folder) {
    throw const FileSystemException('No fiber/app folder above the package.');
  }
  return _fiberAppAbove(parent);
}

void main() {
  test('fiber_app runs strings, strings_unused and strings_clean', () async {
    // Arrange
    final app = packageWith({
      'pubspec.yaml':
          'name: shop\n'
          'publish_to: none\n'
          'environment:\n'
          '  sdk: ">=3.13.0 <4.0.0"\n'
          'dependencies:\n'
          '  flutter:\n'
          '    sdk: flutter\n'
          '  fiber_app:\n'
          '    path: $_fiberApp\n',
      'assets/strings.csv': _csv,
      'lib/main.dart':
          "import 'package:fiber_app/fiber_app.dart';\n"
          "import 'package:shop/gen/strings.g.dart';\n"
          '\n'
          'final label = S.common.next;\n'
          'final date = Format.languageOf(Language.fr).date.long(\n'
          '  DateTime(2026, 11, 27),\n'
          ');\n',
    });
    final pubGet = await _pubGet(app);
    Future<ProcessResult> run(List<String> arguments) =>
        Process.run(dartTool, ['run', ...arguments], workingDirectory: app);

    // Act
    final strings = await run(['fiber_app:strings', 'assets/strings.csv']);
    final unused = await run([
      'fiber_app:strings_unused',
      'assets/strings.csv',
      '--fail',
    ]);
    final clean = await run([
      'fiber_app:strings_clean',
      'assets/strings.csv',
      '--yes',
    ]);
    final wrong = await run(['fiber_app:strings']);
    final analysis = await Process.run(dartTool, [
      'analyze',
      '--no-fatal-warnings',
    ], workingDirectory: app);

    // Assert
    expect(pubGet.exitCode, 0, reason: '${pubGet.stderr}');
    expect(
      strings.stdout,
      contains('Wrote 2 strings'),
      reason: '${strings.stderr}',
    );
    expect(unused.exitCode, 1);
    expect(unused.stdout, contains('S.common.cancel'));
    expect(clean.stdout, contains('Removed 1 rows'));
    expect(
      File(p.join(app, 'assets/strings.csv')).readAsStringSync(),
      'group;id;en;fr\ncommon;next;Next;Suivant\n',
    );
    expect(wrong.exitCode, 64);
    expect(wrong.stderr, contains('Usage: dart run fiber_app:strings'));
    expect(
      File(p.join(app, 'lib/gen/strings.g.dart')).readAsStringSync(),
      contains('enum Language implements TaggedLanguage {'),
    );
    expect(analysis.exitCode, 0, reason: '${analysis.stdout}');
  });

  test('an app without format gets a Language that compiles alone', () async {
    // Arrange
    final app = packageWith({
      'pubspec.yaml':
          'name: plain\n'
          'publish_to: none\n'
          'environment:\n'
          '  sdk: ">=3.13.0 <4.0.0"\n'
          'dependencies:\n'
          '  flutter:\n'
          '    sdk: flutter\n',
      'assets/strings.csv': _csv,
      'lib/main.dart':
          "import 'package:plain/gen/strings.g.dart';\n"
          '\n'
          'final label = S.languageOf(Language.fr).common.next;\n',
    });
    final pubGet = await _pubGet(app);

    // Act
    final strings = await runScript(
      script: 'strings',
      arguments: ['assets/strings.csv'],
      package: app,
    );
    final analysis = await Process.run(dartTool, [
      'analyze',
      '--no-fatal-warnings',
    ], workingDirectory: app);

    // Assert
    expect(pubGet.exitCode, 0, reason: '${pubGet.stderr}');
    expect(strings.exitCode, 0, reason: '${strings.stderr}');
    expect(
      File(p.join(app, 'lib/gen/strings.g.dart')).readAsStringSync(),
      isNot(contains('TaggedLanguage')),
    );
    expect(analysis.exitCode, 0, reason: '${analysis.stdout}');
  });
}

/// Fetches the dependencies of [app] from the pub cache, and from pub.dev
/// when the cache misses one, as on a fresh CI runner whose cache only holds
/// the dependencies of this package.
Future<ProcessResult> _pubGet(String app) async {
  final offline = await Process.run(flutterTool, [
    'pub',
    'get',
    '--offline',
  ], workingDirectory: app);
  if (offline.exitCode == 0) return offline;
  return Process.run(flutterTool, ['pub', 'get'], workingDirectory: app);
}
