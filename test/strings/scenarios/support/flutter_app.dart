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

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../support/temporary_package.dart';

/// The `flutter` tool of the SDK that runs the tests: the one of
/// `FLUTTER_ROOT` when it is set, otherwise the first folder above the
/// `dart` executable that holds `bin/flutter`, whatever the depth of that
/// executable in the SDK.
String get flutterTool {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root != null && root.isNotEmpty) return p.join(root, 'bin', _flutterName);
  return _flutterAbove(p.dirname(Platform.resolvedExecutable));
}

String get _flutterName => Platform.isWindows ? 'flutter.bat' : 'flutter';

String _flutterAbove(String folder) {
  final tool = p.join(folder, 'bin', _flutterName);
  if (File(tool).existsSync()) return tool;
  final parent = p.dirname(folder);
  return parent == folder ? _flutterName : _flutterAbove(parent);
}

/// Creates a Flutter app holding [files] (`lib/...`, `test/...`), runs
/// `flutter test` in it, and returns its output, failing the test when a
/// test of the app fails.
///
/// [pathDependencies] gives the app more dependencies, each name with the
/// folder of its package, such as `fiber_format` and its absolute path.
Future<String> runFlutterApp(
  Map<String, String> files, {
  Map<String, String> pathDependencies = const {},
}) async {
  final app = packageWith({
    'pubspec.yaml':
        'name: scenario_app\n'
        'publish_to: none\n'
        'environment:\n'
        '  sdk: ">=3.13.0 <4.0.0"\n'
        'dependencies:\n'
        '  flutter:\n'
        '    sdk: flutter\n'
        '${_pathDependencyLines(pathDependencies)}'
        'dev_dependencies:\n'
        '  flutter_test:\n'
        '    sdk: flutter\n',
    ...files,
  });
  final pubGet = await Process.run(flutterTool, [
    'pub',
    'get',
    '--offline',
  ], workingDirectory: app);
  expect(pubGet.exitCode, 0, reason: '${pubGet.stdout}${pubGet.stderr}');
  final run = await Process.run(flutterTool, [
    'test',
    '--no-pub',
    '--reporter',
    'expanded',
  ], workingDirectory: app);
  final output = '${run.stdout}${run.stderr}';
  expect(run.exitCode, 0, reason: output);
  return output;
}

/// The lines of a pubspec that declare [dependencies], each name with the
/// folder of its package.
String _pathDependencyLines(Map<String, String> dependencies) => [
  for (final name in dependencies.keys)
    '  $name:\n    path: ${dependencies[name]}\n',
].join();
