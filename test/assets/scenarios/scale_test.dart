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

import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'scenario_project.dart';

/// The time [action] takes, written to stdout under [label] for the
/// report of the run.
Future<T> _timed<T>({
  required String label,
  required Future<T> Function() action,
}) async {
  final watch = Stopwatch()..start();
  final result = await action();
  stdout.writeln('$label: ${watch.elapsedMilliseconds} ms');
  return result;
}

/// An app with [folders] folders of [perFolder] images each, the code of
/// `lib/` using one image out of two, and a pubspec of [pubspec].
ScenarioProject _bigApp({
  required int folders,
  required int perFolder,
  required String pubspec,
}) {
  final app = ScenarioProject.create()
    ..write(file: 'pubspec.yaml', text: pubspec);
  final uses = StringBuffer('final used = [\n');
  for (var folder = 0; folder < folders; folder++) {
    for (var image = 0; image < perFolder; image++) {
      app.write(file: 'assets/f$folder/img_$image.png');
      if (image.isEven) {
        uses.writeln('  Assets.f$folder.img$image,');
      }
    }
  }
  app.write(file: 'lib/main.dart', text: '$uses];\n');
  return app;
}

void main() {
  test('5,000 assets in 50 folders', () async {
    // Arrange
    final app = _bigApp(folders: 50, perFolder: 100, pubspec: 'name: big\n');

    // Act
    final assets = await _timed(
      label: 'assets, 5000 assets',
      action: app.assets,
    );
    final unused = await _timed(
      label: 'unused, 5000 assets',
      action: app.unused,
    );
    final clean = await _timed(
      label: 'clean, 2500 of 5000 assets',
      action: () => app.clean(arguments: ['--yes']),
    );

    // Assert
    expect(assets.exit, CommandExit.success);
    expect(assets.out, contains('Wrote 5000 assets'));
    expect(unused.out, startsWith('2500 unused assets:'));
    expect(clean.exit, CommandExit.success);
    expect(app.filesUnder('assets'), hasLength(2500));
  });

  test('5,000 assets in 500 folders, all undeclared', () async {
    // Arrange
    final app = _bigApp(folders: 500, perFolder: 10, pubspec: 'name: big\n');

    // Act
    final run = await _timed(
      label: 'assets, 500 new folders',
      action: app.assets,
    );

    // Assert
    expect(run.exit, CommandExit.success);
    expect(
      RegExp('- assets/f').allMatches(app.read('pubspec.yaml')),
      hasLength(500),
    );
  });

  test('a pubspec declaring 5,000 files one by one', () async {
    // Arrange
    final pubspec = StringBuffer('name: big\nflutter:\n  assets:\n');
    for (var folder = 0; folder < 50; folder++) {
      for (var image = 0; image < 100; image++) {
        pubspec.writeln('    - assets/f$folder/img_$image.png');
      }
    }
    final app = _bigApp(
      folders: 50,
      perFolder: 100,
      pubspec: pubspec.toString(),
    );

    // Act
    final assets = await _timed(
      label: 'assets, 5000-line pubspec',
      action: app.assets,
    );
    final clean = await _timed(
      label: 'clean, 2500 lines out of a 5000-line pubspec',
      action: () => app.clean(arguments: ['--yes']),
    );

    // Assert
    expect(assets.out, contains('Every asset is already'));
    expect(clean.exit, CommandExit.success);
    expect(
      RegExp('- assets/f').allMatches(app.read('pubspec.yaml')),
      hasLength(2500),
    );
  });
}
