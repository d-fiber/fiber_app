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

@Timeout(Duration(minutes: 3))
library;

import 'dart:io';

import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../support/sdk_tools.dart';
import 'scenario_project.dart';

const String _generated = 'lib/gen/assets.g.dart';

void main() {
  final names = <String, String>{
    'my logo.png': 'myLogo',
    'sign-in.png': 'signIn',
    'a.b.c.png': 'aBC',
    'UPPER.png': 'upper',
    'HTTPServer.png': 'httpserver',
    'café.png': 'cafe',
    'crème brûlée.png': 'cremeBrulee',
    'Ærøskøbing.png': 'aeroskobing',
    'straße.png': 'strasse',
    '日本.png': 'asset',
    '🎉.png': 'asset',
    'logo_日本.png': 'logo',
    '1st.png': 'asset1st',
    '2024-banner.png': 'asset2024Banner',
    'class.png': 'assetClass',
    'in.png': 'assetIn',
    'is.png': 'assetIs',
    'new.png': 'assetNew',
    'all.png': 'assetAll',
    'hashCode.png': 'assetHashCode',
    'toString.png': 'assetToString',
    'runtimeType.png': 'assetRuntimeType',
    'noSuchMethod.png': 'assetNoSuchMethod',
    'LICENSE': 'license',
    'backup.tar.gz': 'backupTar',
    '@@@.png': 'asset',
    r"it's $5.png": 'itS5',
    'await.png': 'assetAwait',
    'yield.png': 'assetYield',
  };
  for (final MapEntry(key: file, value: getter) in names.entries) {
    test('$file becomes Assets.$getter', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/$file']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(gettersOf(app.read(_generated)).first, contains(' $getter = '));
    });
  }

  test('all is free in a sub-folder, where Assets.all is not', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/icons/all.png']);

    // Act
    await app.assets();

    // Assert
    expect(
      unwrapped(app.read(_generated)),
      contains(
        "GenAssetImage get all => const GenAssetImage('assets/icons/all.png');",
      ),
    );
  });

  final collisions = <String, List<String>>{
    'two CJK names': ['中.png', '国.png'],
    'two names of symbols only': ['+.png', '-.png'],
    'a dash and an underscore': ['logo_dark.png', 'logo-dark.png'],
    'a file named like the getter of another': [
      'logo/mark.png',
      'logo.png',
      'logo_png.txt',
    ],
    'two folders named alike': ['my-icons/a.png', 'my_icons/b.png'],
    'a name with and without accent': ['cafe.png', 'café.png'],
  };
  for (final MapEntry(key: kind, value: files) in collisions.entries) {
    test('$kind stop the command rather than numbering them', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch([for (final file in files) 'assets/$file']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.nameConflict);
      expect(run.err, contains('rename one of them'));
      expect(app.exists(_generated), isFalse);
      expect(app.read('pubspec.yaml'), 'name: a\n');
    });
  }

  test(
    'Logo.png and logo.png stop the command on a case-sensitive disk',
    () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/Logo.png', 'assets/logo.png']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.nameConflict);
      expect(
        run.err,
        'assets/Logo.png and assets/logo.png would all be '
        'Assets.logo.png: rename one of them.\n',
      );
    },
    skip: isCaseSensitive ? false : 'the disk does not tell case apart',
  );

  test(
    'photo.JPG and photo.jpg stop the command on a case-sensitive disk',
    () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/photo.JPG', 'assets/photo.jpg']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.nameConflict);
      expect(run.err, contains('Assets.photo.jpg: rename one of them'));
    },
    skip: isCaseSensitive ? false : 'the disk does not tell case apart',
  );

  test('Logo.png and logo.svg make one group, whatever the disk', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/Logo.png', 'assets/logo.svg']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Logo logo = _Logo._();',
      "GenAssetImage get png => const GenAssetImage('assets/Logo.png');",
      "GenAssetSvg get svg => const GenAssetSvg('assets/logo.svg');",
    ]);
  });

  test(
    'names that differ only by separators and case make one group',
    () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch([
          'assets/logo_dark.png',
          'assets/logo-dark.svg',
          'assets/logoDark.jpg',
        ]);

      // Act
      await app.assets();

      // Assert
      expect(gettersOf(app.read(_generated)), [
        'static const _LogoDark logoDark = _LogoDark._();',
        "GenAssetSvg get svg => const GenAssetSvg('assets/logo-dark.svg');",
        "GenAssetImage get jpg => const GenAssetImage('assets/logoDark.jpg');",
        "GenAssetImage get png => const GenAssetImage('assets/logo_dark.png');",
      ]);
    },
  );

  test('a file without extension joins the group of its name', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/logo', 'assets/logo.png']);

    // Act
    await app.assets();

    // Assert
    expect(
      unwrapped(app.read(_generated)),
      contains(
        "GenAssetBinary get asset => const GenAssetBinary('assets/logo');",
      ),
    );
  });

  test('a very long name gives a long getter that works', () async {
    // Arrange
    final long = List.filled(40, 'word').join('_');
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: a\n')
      ..touch(['assets/$long.png']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(unwrapped(app.read(_generated)), contains("'assets/$long.png'"));
  });

  test('the file of unusual names compiles and gives the right paths', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(
        file: 'pubspec.yaml',
        text:
            'name: a\n'
            'environment:\n  sdk: ">=3.13.0 <4.0.0"\n'
            'dependencies:\n'
            '  flutter:\n    sdk: flutter\n'
            '  fiber_app:\n    path: ${Directory.current.path}\n',
      )
      ..touch([
        for (final file in names.keys)
          if (names[file] != 'asset') 'assets/$file',
        'assets/get.png',
        'assets/Function.png',
        'assets/dynamic.png',
        'assets/late.png',
        'assets/required.png',
        'assets/sub/class/2d/x.png',
        'assets/sub/logo.png',
        'assets/sub/logo.svg',
        'assets/sub/logo.class',
      ]);
    await app.assets();
    app.write(
      file: 'lib/use.dart',
      text:
          "import 'gen/assets.g.dart';\n\n"
          'Future<List<Object>> use() async => [\n'
          '  Assets.assetAwait,\n  Assets.assetYield,\n  Assets.get,\n'
          '  Assets.function,\n'
          '  Assets.dynamic,\n  Assets.late,\n  Assets.required,\n'
          '  Assets.assetClass,\n  Assets.assetAll,\n  Assets.itS5,\n'
          '  Assets.sub.assetClass.asset2d.x,\n  Assets.sub.logo.assetClass,\n'
          '  ...Assets.all,\n];\n',
    );

    final pubGet = await Process.run(flutterTool, [
      'pub',
      'get',
      '--offline',
    ], workingDirectory: app.path);

    // Act
    final result = await Process.run(dartTool, [
      'analyze',
      '--fatal-infos',
      p.join(app.path, 'lib'),
    ]);

    // Assert
    expect(pubGet.exitCode, 0, reason: '${pubGet.stderr}');
    expect(
      result.stdout,
      contains('No issues found'),
      reason: '${result.stdout}',
    );
    expect(
      unwrapped(app.read(_generated)),
      contains(
        r"static const GenAssetImage itS5 = GenAssetImage('assets/it\'s \$5.png');",
      ),
    );
  });
}
