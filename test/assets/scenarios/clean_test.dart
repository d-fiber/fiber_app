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

import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'scenario_project.dart';

const String _generated = 'lib/gen/app/assets.g.dart';

/// An app with `assets/images/logo.png`, used by `lib/main.dart`, and the
/// unused `assets/images/old.png`.
ScenarioProject _appWithOneUnused() => ScenarioProject.create()
  ..writeFiles({'pubspec.yaml': 'name: shop\n', 'lib/main.dart': 'final logo = Assets.images.logo;\n'})
  ..touch(['assets/images/logo.png', 'assets/images/old.png']);

void main() {
  group('asking', () {
    test('a dry run lists the files and deletes nothing', () async {
      // Arrange
      final app = _appWithOneUnused();

      // Act
      final run = await app.clean(arguments: ['--dry-run', '--yes']);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(
        run.out,
        '1 files to delete:\n  assets/images/old.png\n'
        'Dry run: nothing deleted.\n',
      );
      expect(app.exists('assets/images/old.png'), isTrue);
      expect(app.exists(_generated), isFalse);
    });

    test('a refused confirmation deletes nothing', () async {
      // Arrange
      final app = _appWithOneUnused();

      // Act
      final run = await app.clean(arguments: const []);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(run.out, endsWith('Nothing deleted.\n'));
      expect(app.exists('assets/images/old.png'), isTrue);
    });

    test('a confirmed question deletes the unused file', () async {
      // Arrange
      final app = _appWithOneUnused();

      // Act
      final run = await app.clean(arguments: const [], isConfirming: true);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(app.filesUnder('assets'), ['assets/images/logo.png']);
      expect(unwrapped(app.read(_generated)), isNot(contains('old.png')));
    });

    test('--yes deletes without asking, then writes the accessors again', () async {
      // Arrange
      final app = _appWithOneUnused();

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(app.filesUnder('assets'), ['assets/images/logo.png']);
      expect(unwrapped(app.read(_generated)), allOf(contains('logo.png'), isNot(contains('old.png'))));
    });

    test('nothing to clean says so and writes nothing', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({'pubspec.yaml': 'name: shop\n', 'lib/main.dart': 'final logo = Assets.images.logo;\n'})
        ..touch(['assets/images/logo.png']);

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.out, 'Every asset is used: nothing to clean.\n');
      expect(app.exists(_generated), isFalse);
    });

    test('without a pubspec nothing is deleted', () async {
      // Arrange
      final app = ScenarioProject.create()..touch(['assets/old.png']);

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.exit, CommandExit.noInput);
      expect(app.exists('assets/old.png'), isTrue);
    });

    test('a hand-written --output stops clean before deleting', () async {
      // Arrange
      final app = _appWithOneUnused();

      // Act
      final run = await app.clean(arguments: ['--yes', '--output', 'lib/main.dart']);

      // Assert
      expect(run.exit, CommandExit.invalidProject);
      expect(app.exists('assets/images/old.png'), isTrue);
      expect(app.read('lib/main.dart'), 'final logo = Assets.images.logo;\n');
    });
  });

  group('folders and pubspec', () {
    test('a folder emptied goes, with its line in the pubspec', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({
          'pubspec.yaml':
              'name: shop\nflutter:\n  assets:\n    - assets/images/\n'
              '    # old icons\n    - assets/images/icons/ # to drop\n'
              '    - assets/data/\n',
          'lib/main.dart': "final a = [Assets.images.logo, 'assets/data/a.json'];\n",
        })
        ..touch([
          'assets/images/logo.png',
          'assets/images/icons/a.png',
          'assets/images/icons/b.png',
          'assets/data/a.json',
        ]);

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.out, contains('Deleted the empty folder assets/images/icons'));
      expect(app.exists('assets/images/icons'), isFalse);
      expect(
        app.read('pubspec.yaml'),
        'name: shop\nflutter:\n  assets:\n    - assets/images/\n'
        '    # old icons\n    - assets/data/\n',
      );
    });

    test('the pubspec keeps CRLF and a flow list when a line goes', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({
          'pubspec.yaml': 'name: shop\r\nflutter:\r\n  assets: [assets/old/, assets/keep/]\r\n',
          'lib/main.dart': 'final a = Assets.keep.y;\n',
        })
        ..touch(['assets/old/x.png', 'assets/keep/y.png']);

      // Act
      await app.clean(arguments: ['--yes']);

      // Assert
      expect(app.read('pubspec.yaml'), contains('assets/keep/]\r\n'));
      expect(app.read('pubspec.yaml'), isNot(contains('old')));
    });

    test('the last line going takes the assets key with it', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({
          'pubspec.yaml':
              'name: shop\nflutter:\n  uses-material-design: true\n'
              '  assets:\n    - assets/old/\n',
          'lib/main.dart': '',
        })
        ..touch(['assets/old/x.png']);

      // Act
      await app.clean(arguments: ['--yes']);

      // Assert
      expect(app.read('pubspec.yaml'), 'name: shop\nflutter:\n  uses-material-design: true\n');
    });

    test('a folder of placeholders the deletion did not empty stays', () async {
      // Arrange
      final app = _appWithOneUnused()..touch(['assets/later/.gitkeep']);

      // Act
      await app.clean(arguments: ['--yes']);

      // Assert
      expect(app.exists('assets/later/.gitkeep'), isTrue);
    });

    test('the variants of an unused file go with it', () async {
      // Arrange
      final app = _appWithOneUnused()
        ..touch(['assets/images/2.0x/old.png', 'assets/images/3.0x/old.png', 'assets/images/2.0x/logo.png']);

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.out, contains('3 files to delete'));
      expect(app.filesUnder('assets'), ['assets/images/2.0x/logo.png', 'assets/images/logo.png']);
    });
  });

  group('renamed getters', () {
    test('every way of writing a chain is renamed, comments kept', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({
          'pubspec.yaml': 'name: shop\n',
          'lib/main.dart':
              "import 'gen/app/assets.g.dart' as gen;\n"
              'final a = Assets.logo.png;\n'
              'final b = Assets\n    .logo\n    .png;\n'
              'final c = Assets /* brand */ .logo.png;\n'
              'final d = Assets.logo // brand\n    .png;\n'
              'final e = gen.Assets.logo.png;\n'
              'final f = <String>[]..add(Assets.logo.png)..add(Assets.logo.png);\n'
              'final g = Assets.logo.png.length;\n',
        })
        ..touch(['assets/logo.png', 'assets/logo.svg']);

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(
        app.read('lib/main.dart'),
        "import 'gen/app/assets.g.dart' as gen;\n"
        'final a = Assets.logo;\n'
        'final b = Assets\n    .logo;\n'
        'final c = Assets /* brand */ .logo;\n'
        'final d = Assets.logo;\n'
        'final e = gen.Assets.logo;\n'
        'final f = <String>[]..add(Assets.logo)..add(Assets.logo);\n'
        'final g = Assets.logo.length;\n',
      );
    });

    test('every folder of the package is renamed but other packages', () async {
      // Arrange
      const use = 'final a = Assets.logo.png;\n';
      final app = ScenarioProject.create()
        ..writeFiles({
          'pubspec.yaml': 'name: shop\n',
          'lib/main.dart': use,
          'test/main_test.dart': use,
          'integration_test/app_test.dart': use,
          'bin/tool.dart': use,
          'tool/build.dart': use,
          'example/pubspec.yaml': 'name: example\n',
          'example/lib/main.dart': use,
          'build/cache.dart': use,
          '.dart_tool/x.dart': use,
        })
        ..touch(['assets/logo.png', 'assets/logo.svg']);

      // Act
      await app.clean(arguments: ['--yes']);

      // Assert
      for (final file in [
        'lib/main.dart',
        'test/main_test.dart',
        'integration_test/app_test.dart',
        'bin/tool.dart',
        'tool/build.dart',
      ]) {
        expect(app.read(file), 'final a = Assets.logo;\n', reason: file);
      }
      for (final file in ['example/lib/main.dart', 'build/cache.dart', '.dart_tool/x.dart']) {
        expect(app.read(file), use, reason: file);
      }
    });

    test('a folder going drops the extension of the file of its name', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({'pubspec.yaml': 'name: shop\n', 'lib/main.dart': 'final a = Assets.logoPng;\n'})
        ..touch(['assets/logo.png', 'assets/logo/old.png']);

      // Act
      await app.clean(arguments: ['--yes']);

      // Assert
      expect(app.read('lib/main.dart'), 'final a = Assets.logo;\n');
    });
  });

  group('files clean must not or cannot delete', () {
    test('a file under a link to a folder is kept, its target too', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({'pubspec.yaml': 'name: shop\n', 'lib/main.dart': ''})
        ..touch(['shared/brand/mark.png', 'shared/icon.png'])
        ..link(link: 'assets/brand', target: '../shared/brand')
        ..link(link: 'assets/icon.png', target: '../shared/icon.png');

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(run.out, contains('1 unused assets kept'));
      expect(app.exists('shared/brand/mark.png'), isTrue);
      expect(app.exists('assets/brand'), isTrue);
      expect(app.exists('assets/icon.png'), isFalse);
      expect(app.exists('shared/icon.png'), isTrue);
    });

    test('a file it cannot delete is reported, the rest is cleaned', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..writeFiles({
          'pubspec.yaml':
              'name: shop\nflutter:\n  assets:\n    - assets/\n'
              '    - assets/locked/\n    - assets/old/\n',
          'lib/main.dart': '',
        })
        ..touch(['assets/root.png', 'assets/locked/x.png', 'assets/old/y.png']);
      Process.runSync('chmod', ['555', p.join(app.path, 'assets/locked')]);

      // Act
      final run = await app.clean(arguments: ['--yes']);

      // Assert
      expect(run.exit, CommandExit.cannotWrite);
      expect(run.err, contains('Cannot write assets/locked/x.png'));
      expect(app.filesUnder('assets'), ['assets/locked/x.png']);
      expect(
        app.read('pubspec.yaml'),
        'name: shop\nflutter:\n  assets:\n    - assets/\n'
        '    - assets/locked/\n',
      );
      expect(
        gettersOf(app.read(_generated)),
        contains("GenAssetImage get x => const GenAssetImage('assets/locked/x.png');"),
      );
    }, skip: Platform.isWindows ? 'chmod is not available' : false);
  });
}
