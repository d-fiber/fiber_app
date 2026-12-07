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

/// An app with folders, a group, variants, unicode names and code that
/// uses part of them.
ScenarioProject _mixedApp() => ScenarioProject.create()
  ..writeAll({
    'pubspec.yaml': 'name: shop\nflutter:\n  assets:\n    - assets/images/\n',
    'lib/main.dart':
        'final a = [Assets.images.logo.png, Assets.data.menu, '
        'Assets.images.icons.cafe];\n',
  })
  ..touch([
    'assets/images/logo.png',
    'assets/images/logo.svg',
    'assets/images/2.0x/logo.png',
    'assets/images/icons/café.png',
    'assets/images/icons/old.png',
    'assets/data/menu.json',
    'assets/data/old/legacy.json',
  ]);

void main() {
  test('assets twice gives the same file and the same pubspec', () async {
    // Arrange
    final app = _mixedApp();
    await app.assets();
    final generated = unwrapped(app.read(_generated));
    final pubspec = app.read('pubspec.yaml');

    // Act
    final run = await app.assets();

    // Assert
    expect(unwrapped(app.read(_generated)), generated);
    expect(app.read('pubspec.yaml'), pubspec);
    expect(run.out, contains('Every asset is already in pubspec.yaml'));
  });

  test('assets after clean changes nothing', () async {
    // Arrange
    final app = _mixedApp();
    await app.assets();
    await app.clean(arguments: ['--yes']);
    final generated = unwrapped(app.read(_generated));
    final pubspec = app.read('pubspec.yaml');

    // Act
    await app.assets();

    // Assert
    expect(unwrapped(app.read(_generated)), generated);
    expect(app.read('pubspec.yaml'), pubspec);
  });

  test(
    'unused after clean lists nothing, and clean again has nothing to do',
    () async {
      // Arrange
      final app = _mixedApp();
      await app.assets();
      final first = await app.clean(arguments: ['--yes']);

      // Act
      final unused = await app.unused(['--fail']);
      final second = await app.clean(arguments: ['--yes']);

      // Assert
      expect(
        first.out,
        contains('Assets.images.logo.png becomes Assets.images.logo'),
      );
      expect(unused.exit, CommandExit.success);
      expect(unused.out, 'Every asset is used.\n');
      expect(second.out, 'Every asset is used: nothing to clean.\n');
      expect(app.filesUnder('assets'), [
        'assets/data/menu.json',
        'assets/images/2.0x/logo.png',
        'assets/images/icons/café.png',
        'assets/images/logo.png',
      ]);
    },
  );
}
