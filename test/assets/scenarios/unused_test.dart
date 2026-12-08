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

import 'package:fiber_app/src/tooling/assets/command/command_console.dart';
import 'package:fiber_app/src/tooling/assets/command/unused_assets_command.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'scenario_project.dart';

/// An app with the single asset `assets/images/logo.png` and [code] in
/// `lib/main.dart`.
ScenarioProject _appUsing(String code) => ScenarioProject.create()
  ..writeAll({'pubspec.yaml': 'name: shop\n', 'lib/main.dart': code})
  ..touch(['assets/images/logo.png']);

void main() {
  final usedBy = <String, String>{
    'a getter': 'final a = Assets.images.logo;',
    'a getter split over lines': 'final a = Assets\n    .images\n    .logo;',
    'its whole folder': 'void f() => show(Assets.images);',
    'a raw path': "final a = 'assets/images/logo.png';",
    'a path split in adjacent strings':
        "final a = 'assets/' 'images/logo.png';",
    'a raw path of a package':
        "final a = 'packages/shop/assets/images/logo.png';",
    'an interpolated folder': r"final a = 'assets/images/$name.png';",
    'an interpolated name from a slash': r"final a = '$folder/logo.png';",
    'a folder read through a variable':
        'final images = Assets.images;\nfinal a = images.logo;',
    'an aliased import':
        "import 'gen/assets.g.dart' as gen;\nfinal a = gen.Assets.images.logo;",
    'a file with syntax errors': 'final a = Assets.images.logo;\nvoid (',
  };
  for (final MapEntry(key: way, value: code) in usedBy.entries) {
    test('an asset used through $way is used', () async {
      // Arrange
      final app = _appUsing(code);

      // Act
      final run = await app.unused(['--fail']);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(run.out, 'Every asset is used.\n');
    });
  }

  final notUsedBy = <String, String>{
    'a comment': '// Assets.images.logo\n/* assets/images/logo.png */',
    'a doc comment': '/// Shows [Assets.images.logo].\nvoid f() {}',
    'Assets.all': 'final all = Assets.all;',
    'a mere start of its name': "final a = 'assets/images/lo';",
    'a name built from scratch': r"final a = '$folder$name';",
    'an interpolated extension only': r"final a = '$name.png';",
  };
  for (final MapEntry(key: way, value: code) in notUsedBy.entries) {
    test('an asset only named in $way is unused', () async {
      // Arrange
      final app = _appUsing(code);

      // Act
      final run = await app.unused(['--fail']);

      // Assert
      expect(run.exit, CommandExit.unusedFound);
      expect(run.out, '1 unused assets:\n  assets/images/logo.png\n');
    });
  }

  test(
    'the generated file does not count, another generated file does',
    () async {
      // Arrange
      final app = _appUsing('')..touch(['assets/images/icon.png']);
      await app.assets();
      app.write(
        file: 'lib/model.g.dart',
        text: "const icon = 'assets/images/icon.png';\n",
      );

      // Act
      final run = await app.unused();

      // Assert
      expect(run.out, '1 unused assets:\n  assets/images/logo.png\n');
    },
  );

  test('test/ and integration_test/ count with --include-test only', () async {
    // Arrange
    final app = _appUsing('')
      ..touch(['assets/images/icon.png'])
      ..writeAll({
        'test/logo_test.dart': 'final a = Assets.images.logo;',
        'integration_test/icon_test.dart': 'final a = Assets.images.icon;',
      });

    // Act
    final plain = await app.unused();
    final withTests = await app.unused(['--include-test']);

    // Assert
    expect(plain.out, contains('2 unused assets:'));
    expect(withTests.out, 'Every asset is used.\n');
  });

  test('bin/, tool/ and example/ never count', () async {
    // Arrange
    final app = _appUsing('')
      ..writeAll({
        'bin/main.dart': 'final a = Assets.images.logo;',
        'tool/main.dart': 'final a = Assets.images.logo;',
        'example/lib/main.dart': 'final a = Assets.images.logo;',
      });

    // Act
    final run = await app.unused(['--include-test']);

    // Assert
    expect(run.out, contains('assets/images/logo.png'));
  });

  test('another package of the monorepo does not count', () async {
    // Arrange
    final repo = ScenarioProject.create()
      ..writeAll({
        'shop/pubspec.yaml': 'name: shop\n',
        'shop/lib/main.dart': '',
        'admin/pubspec.yaml': 'name: admin\n',
        'admin/lib/main.dart':
            "final a = 'packages/shop/assets/images/logo.png';",
      })
      ..touch(['shop/assets/images/logo.png']);

    // Act
    final run = await const UnusedAssetsCommand().execute(
      arguments: const [],
      project: p.join(repo.path, 'shop'),
      console: CommandConsole(
        out: StringBuffer(),
        err: StringBuffer(),
        confirm: (_) => false,
      ),
    );

    // Assert
    expect(run, CommandExit.success);
  });

  test('the launcher icons of the pubspec count, and a font counts by its '
      'family name in the code', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml':
            'name: shop\nflutter_launcher_icons:\n'
            '  image_path: assets/icon/app.png\nflutter:\n  assets:\n'
            '    - assets/icon/\n  fonts:\n    - family: Inter\n'
            '      fonts:\n        - asset: assets/fonts/Inter.ttf\n',
        'lib/main.dart': "const family = 'Inter';\n",
      })
      ..touch([
        'assets/icon/app.png',
        'assets/icon/old.png',
        'assets/fonts/Inter.ttf',
      ]);

    // Act
    final run = await app.unused();

    // Assert
    expect(run.out, '1 unused assets:\n  assets/icon/old.png\n');
  });

  test('a Dart file that is not UTF-8 stops unused', () async {
    // Arrange
    final app = _appUsing('');
    File(p.join(app.path, 'lib/latin1.dart'))
        .writeAsBytesSync([0x2F, 0x2F, 0x20, 0xE9, 0xE8, 0x0A]);

    // Act
    final run = await app.unused();

    // Assert
    expect(run.exit, CommandExit.noInput);
    expect(run.err, contains('Cannot read lib/latin1.dart as UTF-8'));
  });

  test('a font declared in the pubspec but named nowhere in the code is '
      'unused', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..writeAll({
        'pubspec.yaml':
            'name: shop\nflutter:\n  fonts:\n    - family: Inter\n'
            '      fonts:\n        - asset: assets/fonts/Inter.ttf\n',
        'lib/main.dart': '',
      })
      ..touch(['assets/fonts/Inter.ttf']);

    // Act
    final run = await app.unused();

    // Assert
    expect(run.out, '1 unused assets:\n  assets/fonts/Inter.ttf\n');
  });
}
