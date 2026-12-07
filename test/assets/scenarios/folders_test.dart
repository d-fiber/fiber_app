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

import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'scenario_project.dart';

const String _generated = 'lib/gen/assets.g.dart';

void main() {
  test('ten levels of folders give ten getters and one declaration', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/a/b/c/d/e/f/g/h/i/j/deep.png']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(
      unwrapped(app.read(_generated)),
      contains(
        "GenAssetImage get deep => const GenAssetImage('assets/a/b/c/d/e/f/g/h/i/j/deep.png');",
      ),
    );
    expect(
      unwrapped(app.read(_generated)),
      contains('final class _ABCDEFGHIJ {'),
    );
    expect(
      app.read('pubspec.yaml'),
      'name: a\nflutter:\n  assets:\n    - assets/a/b/c/d/e/f/g/h/i/j/\n',
    );
  });

  test('a file alone next to the folder of its name takes its extension', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo/mark.png', 'assets/logo.png']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Logo logo = _Logo._();',
      "static const GenAssetImage logoPng = GenAssetImage('assets/logo.png');",
      "GenAssetImage get mark => const GenAssetImage('assets/logo/mark.png');",
    ]);
  });

  test('a group next to the folder of its name stops the command', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo/mark.png', 'assets/logo.png', 'assets/logo.svg']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.nameConflict);
    expect(run.err, contains('The folder assets/logo/ and the files'));
    expect(app.exists(_generated), isFalse);
  });

  final folderNames = <String, String>{
    'class': 'assetClass',
    'new': 'assetNew',
    '2d': 'asset2d',
    '404': 'asset404',
    'logo.png': 'logoPng',
    'my icons': 'myIcons',
  };
  for (final MapEntry(key: folder, value: getter) in folderNames.entries) {
    test('the folder $folder/ becomes Assets.$getter', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/$folder/x.png']);

      // Act
      await app.assets();

      // Assert
      expect(gettersOf(app.read(_generated)).first, contains(' $getter = '));
      expect(app.read('pubspec.yaml'), contains('- assets/$folder/\n'));
    });
  }

  test('variant folders get no getter and no declaration', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch([
        'assets/images/logo.png',
        'assets/images/1.5x/logo.png',
        'assets/images/2.0x/logo.png',
        'assets/images/3.0x/logo.png',
      ]);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.err, isEmpty);
    expect(gettersOf(app.read(_generated)), [
      'static const _Images images = _Images._();',
      "GenAssetImage get logo => const GenAssetImage('assets/images/logo.png');",
    ]);
    expect(
      app.read('pubspec.yaml'),
      'name: a\nflutter:\n  assets:\n    - assets/images/\n',
    );
  });

  test('a variant without its main file is reported, not named', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/images/logo.png', 'assets/images/2.0x/badge.png']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(
      run.err,
      contains('Warning: assets/images/2.0x/badge.png is a resolution variant'),
    );
    expect(unwrapped(app.read(_generated)), isNot(contains('badge')));
  });

  test('a folder 2.0x/ with no main file at all is reported too', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo.png', 'assets/screens/2.0x/home.png']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.err, contains('assets/screens/2.0x/home.png'));
    expect(app.read('pubspec.yaml'), isNot(contains('screens')));
  });

  test('a link to a file and a link to a folder are followed', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['shared/brand/mark.png', 'shared/icon.png'])
      ..link(link: 'assets/brand', target: '../shared/brand')
      ..link(link: 'assets/icon.png', target: '../shared/icon.png');

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(gettersOf(app.read(_generated)), [
      'static const _Brand brand = _Brand._();',
      "static const GenAssetImage icon = GenAssetImage('assets/icon.png');",
      "GenAssetImage get mark => const GenAssetImage('assets/brand/mark.png');",
    ]);
  });

  test('a link loop stops the command before writing anything', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/images/logo.png'])
      ..link(link: 'assets/images/loop', target: '..');

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.invalidProject);
    expect(
      run.err,
      contains('The link assets/images/loop/ points to a folder'),
    );
    expect(app.exists(_generated), isFalse);
    expect(app.read('pubspec.yaml'), 'name: a\n');
  });

  test('a broken link is left out', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo.png'])
      ..link(link: 'assets/gone.png', target: 'nowhere.png');

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(unwrapped(app.read(_generated)), isNot(contains('gone')));
  });

  test('empty nested folders get no getter and no declaration', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo.png'])
      ..folder('assets/empty/nested/deeper');

    // Act
    await app.assets();

    // Assert
    expect(unwrapped(app.read(_generated)), isNot(contains('empty')));
    expect(app.read('pubspec.yaml'), isNot(contains('empty')));
  });

  test('folders whose classes would share a name get a number', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/a_b/c/x.png', 'assets/a/b_c/y.png']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(unwrapped(app.read(_generated)), contains('final class _ABC {'));
    expect(unwrapped(app.read(_generated)), contains('final class _ABC2 {'));
  });
}
