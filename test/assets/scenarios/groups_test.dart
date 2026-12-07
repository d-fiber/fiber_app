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
  test('two extensions make a group with a getter each', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/images/logo.png', 'assets/images/logo.svg']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Images images = _Images._();',
      '_ImagesLogo get logo => const _ImagesLogo._();',
      "GenAssetImage get png => const GenAssetImage('assets/images/logo.png');",
      "GenAssetSvg get svg => const GenAssetSvg('assets/images/logo.svg');",
    ]);
  });

  test('three extensions make a group of three', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo.png', 'assets/logo.svg', 'assets/logo.webp']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Logo logo = _Logo._();',
      "GenAssetImage get png => const GenAssetImage('assets/logo.png');",
      "GenAssetSvg get svg => const GenAssetSvg('assets/logo.svg');",
      "GenAssetImage get webp => const GenAssetImage('assets/logo.webp');",
    ]);
  });

  test('a group at the root is a constant of Assets', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo.png', 'assets/logo.svg']);

    // Act
    await app.assets();

    // Assert
    expect(
      unwrapped(app.read(_generated)),
      contains('static const _Logo logo = _Logo._();'),
    );
  });

  test('a group losing one of two files turns back into a getter', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml': 'name: a\n',
        'lib/main.dart': 'final a = Assets.logo.png;\n',
        'test/main_test.dart': 'final b = Assets.logo.png;\n',
      })
      ..touch(['assets/logo.png', 'assets/logo.svg']);
    await app.assets();

    // Act
    final run = await app.clean(arguments: ['--yes']);

    // Assert
    expect(run.exit, CommandExit.success);
    expect(run.out, contains('Assets.logo.png becomes Assets.logo'));
    expect(app.read('lib/main.dart'), 'final a = Assets.logo;\n');
    expect(app.read('test/main_test.dart'), 'final b = Assets.logo;\n');
    expect(gettersOf(app.read(_generated)), [
      "static const GenAssetImage logo = GenAssetImage('assets/logo.png');",
    ]);
  });

  test('a group losing two of three files turns back into a getter', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml': 'name: a\n',
        'lib/main.dart': 'final a = Assets.logo.webp;\n',
      })
      ..touch(['assets/logo.png', 'assets/logo.svg', 'assets/logo.webp']);
    await app.assets();

    // Act
    final run = await app.clean(arguments: ['--yes']);

    // Assert
    expect(run.out, contains('2 files to delete'));
    expect(app.read('lib/main.dart'), 'final a = Assets.logo;\n');
  });

  test('a group losing one of three files stays a group', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml': 'name: a\n',
        'lib/main.dart': 'final a = [Assets.logo.webp, Assets.logo.png];\n',
      })
      ..touch(['assets/logo.png', 'assets/logo.svg', 'assets/logo.webp']);
    await app.assets();

    // Act
    final run = await app.clean(arguments: ['--yes']);

    // Assert
    expect(run.out, isNot(contains('becomes')));
    expect(
      app.read('lib/main.dart'),
      'final a = [Assets.logo.webp, Assets.logo.png];\n',
    );
  });

  test('a file gaining a sibling turns into a group, so its uses no longer '
      'compile', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo.png']);
    await app.assets();
    final before = unwrapped(app.read(_generated));
    app.touch(['assets/logo.svg']);

    // Act
    await app.assets();

    // Assert
    expect(
      before,
      contains(
        "static const GenAssetImage logo = GenAssetImage('assets/logo.png');",
      ),
    );
    expect(
      unwrapped(app.read(_generated)),
      contains('static const _Logo logo = _Logo._();'),
    );
  });

  test('the whole group in use keeps every file of it', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml': 'name: a\n',
        'lib/main.dart': 'final logo = Assets.logo;\n',
      })
      ..touch(['assets/logo.png', 'assets/logo.svg']);

    // Act
    final run = await app.unused();

    // Assert
    expect(run.out, 'Every asset is used.\n');
  });
}
