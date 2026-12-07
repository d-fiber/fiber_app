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

import 'package:fiber_app/src/assets/command/console/command_console.dart';
import 'package:fiber_app/src/assets/command/generate/generate_assets_command.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import 'scenario_project.dart';

const String _generated = 'lib/gen/assets.g.dart';

void main() {
  group('the assets folder', () {
    test('a missing assets folder stops before writing anything', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n');

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.noInput);
      expect(run.err, contains('No assets folder assets/'));
      expect(app.exists('lib'), isFalse);
    });

    test('an empty assets folder gives an empty Assets.all', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..folder('assets');

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(run.out, contains('Wrote 0 assets'));
      expect(
        unwrapped(app.read(_generated)),
        contains('static const List<String> all = [];'),
      );
      expect(app.read('pubspec.yaml'), 'name: a\n');
    });

    test('an assets folder of hidden files only counts as empty', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/.DS_Store', 'assets/images/.gitkeep']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(run.out, contains('Wrote 0 assets'));
      expect(app.read('pubspec.yaml'), 'name: a\n');
    });

    test('an assets file instead of a folder stops the command', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..write(file: 'assets');

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.noInput);
      expect(run.err, contains('No assets folder assets/'));
    });

    for (final root in ['.', '..', '../shared', '/tmp/assets']) {
      test('--root $root, not inside the app, is refused', () async {
        // Arrange
        final app = ScenarioProject.create()
          ..write(file: 'pubspec.yaml', text: 'name: a\n')
          ..touch(['assets/logo.png', 'lib/main.dart']);

        // Act
        final run = await app.clean(arguments: ['--root', root, '--yes']);

        // Assert
        expect(run.exit, CommandExit.invalidProject);
        expect(run.err, contains('is not a folder inside the app'));
        expect(app.exists('lib/main.dart'), isTrue);
        expect(app.exists('pubspec.yaml'), isTrue);
      });
    }

    test('an assets folder holding Dart code is refused', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['src/logo.png', 'src/main.dart']);

      // Act
      final run = await app.clean(arguments: ['--root', 'src', '--yes']);

      // Assert
      expect(run.exit, CommandExit.invalidProject);
      expect(run.err, contains('src/ holds src/main.dart'));
      expect(app.exists('src/main.dart'), isTrue);
    });

    test('--root ./assets/ is the same as --root assets', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/logo.png']);

      // Act
      final run = await app.assets(['--root', './assets/']);

      // Assert
      expect(run.exit, CommandExit.success);
      expect(unwrapped(app.read(_generated)), contains("'assets/logo.png'"));
      expect(app.read('pubspec.yaml'), contains('- assets/\n'));
    });
  });

  group('where the command runs', () {
    test('without a pubspec, assets stops before writing anything', () async {
      // Arrange
      final app = ScenarioProject.create()..touch(['assets/logo.png']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.noInput);
      expect(run.err, contains('No pubspec.yaml in ${app.path}'));
      expect(app.exists('lib'), isFalse);
    });

    test('from a sub-folder, the message names the root of the app', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/logo.png', 'lib/assets/x.png']);

      // Act
      final run = await const GenerateAssetsCommand().execute(
        arguments: const [],
        project: p.join(app.path, 'lib'),
        console: CommandConsole(
          out: StringBuffer(),
          err: StringBuffer(),
          confirm: (_) => false,
        ),
      );

      // Assert
      expect(run, CommandExit.noInput);
      expect(app.exists('lib/lib'), isFalse);
    });

    test('the message from a sub-folder tells where to run', () {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['lib/assets/x.png']);

      // Act
      final message = PubspecNotFound(
        project: p.join(app.path, 'lib'),
        parent: app.path,
      ).message;

      // Assert
      expect(message, contains('run the command from the root of the app'));
      expect(message, endsWith('${app.path}.'));
    });

    test('unused only reads, so it runs without a pubspec', () async {
      // Arrange
      final app = ScenarioProject.create()..touch(['assets/logo.png']);

      // Act
      final run = await app.unused();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(run.out, contains('assets/logo.png'));
    });

    test('a package of a monorepo is cleaned on its own', () async {
      // Arrange
      final repo = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text: 'name: repo\nworkspace:\n  - packages/shop\n',
        )
        ..write(
          file: 'packages/shop/pubspec.yaml',
          text: 'name: shop\nresolution: workspace\n',
        )
        ..touch(['packages/shop/assets/logo.png', 'assets/root.png']);

      // Act
      final run = await const GenerateAssetsCommand().execute(
        arguments: const [],
        project: p.join(repo.path, 'packages/shop'),
        console: CommandConsole(
          out: StringBuffer(),
          err: StringBuffer(),
          confirm: (_) => false,
        ),
      );

      // Assert
      expect(run, CommandExit.success);
      expect(
        repo.read('packages/shop/$_generated'),
        contains("'assets/logo.png'"),
      );
      expect(repo.read('packages/shop/pubspec.yaml'), contains('- assets/'));
      expect(repo.read('pubspec.yaml'), isNot(contains('flutter')));
    });
  });

  group('the pubspec', () {
    test('without a flutter section, flutter: assets: is added', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/images/logo.png']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(
        app.read('pubspec.yaml'),
        'name: a\nflutter:\n  assets:\n    - assets/images/\n',
      );
    });

    test('an empty flutter: entry gets its assets', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\nflutter:\n')
        ..touch(['assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(
        app.read('pubspec.yaml'),
        'name: a\nflutter:\n  assets:\n    - assets/images/\n',
      );
    });

    test('a flutter section without assets: keeps its other keys', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text: 'name: a\nflutter:\n  uses-material-design: true\n',
        )
        ..touch(['assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(
        app.read('pubspec.yaml'),
        'name: a\nflutter:\n  assets:\n    - assets/images/\n'
        '  uses-material-design: true\n',
      );
    });

    final invalidPubspecs = <String, String>{
      'assets: as a text': 'name: a\nflutter:\n  assets: assets/\n',
      'flutter: as a list': 'name: a\nflutter:\n  - assets/\n',
      'invalid YAML': 'name: a\nflutter: [\n',
      'fonts: as a map': 'name: a\nflutter:\n  fonts:\n    a: b\n',
      'an asset entry as a number': 'name: a\nflutter:\n  assets:\n    - 3\n',
      'a list at the top': '- a\n',
    };
    for (final MapEntry(key: shape, value: yaml) in invalidPubspecs.entries) {
      test('a pubspec with $shape is refused and left as is', () async {
        // Arrange
        final app = ScenarioProject.create()
          ..write(file: 'pubspec.yaml', text: yaml)
          ..touch(['assets/images/logo.png']);

        // Act
        final run = await app.assets();

        // Assert
        expect(run.exit, CommandExit.invalidProject);
        expect(run.err, startsWith('pubspec.yaml '));
        expect(app.read('pubspec.yaml'), yaml);
        expect(app.exists(_generated), isFalse);
      });
    }

    test('files declared one by one count as their folder', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text: 'name: a\nflutter:\n  assets:\n    - assets/images/logo.png\n',
        )
        ..touch(['assets/images/logo.png']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.out, contains('Every asset is already in pubspec.yaml'));
    });

    test(
      'a new file next to files declared one by one adds the folder',
      () async {
        // Arrange
        final app = ScenarioProject.create()
          ..write(
            file: 'pubspec.yaml',
            text:
                'name: a\nflutter:\n  assets:\n    - assets/images/logo.png\n',
          )
          ..touch(['assets/images/logo.png', 'assets/images/icon.png']);

        // Act
        await app.assets();

        // Assert
        expect(
          app.read('pubspec.yaml'),
          endsWith('- assets/images/logo.png\n    - assets/images/\n'),
        );
      },
    );

    test('a folder declared without its trailing slash is refused', () async {
      // Arrange
      const yaml = 'name: a\nflutter:\n  assets:\n    - assets/images\n';
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: yaml)
        ..touch(['assets/images/logo.png']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.invalidProject);
      expect(run.err, contains('write assets/images/.'));
      expect(app.read('pubspec.yaml'), yaml);
    });

    test('./assets/images/ counts as assets/images/', () async {
      // Arrange
      const yaml = 'name: a\nflutter:\n  assets:\n    - ./assets/images/\n';
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: yaml)
        ..touch(['assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(app.read('pubspec.yaml'), yaml);
    });

    test('quoted paths count as declared', () async {
      // Arrange
      const yaml =
          'name: a\nflutter:\n  assets:\n'
          '    - "assets/images/"\n    - \'assets/data/\'\n';
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: yaml)
        ..touch(['assets/images/logo.png', 'assets/data/menu.json']);

      // Act
      await app.assets();

      // Assert
      expect(app.read('pubspec.yaml'), yaml);
    });

    test('fonts of the fonts: section are not declared again', () async {
      // Arrange
      const yaml =
          'name: a\nflutter:\n  fonts:\n    - family: Inter\n'
          '      fonts:\n        - asset: assets/fonts/Inter.ttf\n';
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: yaml)
        ..touch(['assets/fonts/Inter.ttf']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(app.read('pubspec.yaml'), yaml);
      expect(
        unwrapped(app.read(_generated)),
        contains("GenAssetFont get inter => const GenAssetFont('Inter');"),
      );
    });

    test('comments and blank lines are kept', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text:
              'name: a # the app\n\n# Flutter\nflutter:\n\n  # assets\n'
              '  assets:\n    - assets/data/ # data\n',
        )
        ..touch(['assets/data/menu.json', 'assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(
        app.read('pubspec.yaml'),
        'name: a # the app\n\n# Flutter\nflutter:\n\n  # assets\n'
        '  assets:\n    - assets/data/ # data\n    - assets/images/\n',
      );
    });

    test('CRLF line endings are kept', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text: 'name: a\r\nflutter:\r\n  assets:\r\n    - assets/data/\r\n',
        )
        ..touch(['assets/data/menu.json', 'assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(
        app.read('pubspec.yaml'),
        'name: a\r\nflutter:\r\n  assets:\r\n    - assets/data/\r\n'
        '    - assets/images/\r\n',
      );
    });

    test('an indentation of four spaces is kept', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text: 'name: a\nflutter:\n    assets:\n        - assets/data/\n',
        )
        ..touch(['assets/data/menu.json', 'assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(
        app.read('pubspec.yaml'),
        'name: a\nflutter:\n    assets:\n        - assets/data/\n'
        '        - assets/images/\n',
      );
    });

    test('a flow-style list gets the new folder in the same style', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(
          file: 'pubspec.yaml',
          text: 'name: a\nflutter:\n  assets: [assets/data/]\n',
        )
        ..touch(['assets/data/menu.json', 'assets/images/logo.png']);

      // Act
      await app.assets();

      // Assert
      expect(
        app.read('pubspec.yaml'),
        'name: a\nflutter:\n  assets: [assets/data/, assets/images/]\n',
      );
    });
  });

  group('the generated file', () {
    test('a missing lib/gen folder is created', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/logo.png']);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(app.exists(_generated), isTrue);
    });

    test('a generated file edited by hand is written again', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..touch(['assets/logo.png']);
      await app.assets();
      app.write(
        file: _generated,
        text: '${unwrapped(app.read(_generated))}\nconst hack = 1;\n',
      );

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(unwrapped(app.read(_generated)), isNot(contains('hack')));
    });

    test('a hand-written file given as --output is never erased', () async {
      // Arrange
      final app = ScenarioProject.create()
        ..write(file: 'pubspec.yaml', text: 'name: a\n')
        ..write(file: 'lib/main.dart', text: 'void main() {}\n')
        ..touch(['assets/logo.png']);

      // Act
      final run = await app.assets(['--output', 'lib/main.dart']);

      // Assert
      expect(run.exit, CommandExit.invalidProject);
      expect(
        run.err,
        contains('lib/main.dart was not written by the assets package'),
      );
      expect(app.read('lib/main.dart'), 'void main() {}\n');
      expect(app.read('pubspec.yaml'), 'name: a\n');
    });

    for (final output in ['gen.txt', '../gen.dart', 'assets/gen.dart']) {
      test('--output $output is refused', () async {
        // Arrange
        final app = ScenarioProject.create()
          ..write(file: 'pubspec.yaml', text: 'name: a\n')
          ..touch(['assets/logo.png']);

        // Act
        final run = await app.assets(['--output', output]);

        // Assert
        expect(run.exit, CommandExit.invalidProject);
        expect(run.err, contains('--output $output is not a .dart file'));
      });
    }

    test(
      'a read-only generated file stops the command with a message',
      () async {
        // Arrange
        final app = ScenarioProject.create()
          ..write(file: 'pubspec.yaml', text: 'name: a\n')
          ..touch(['assets/logo.png']);
        await app.assets();
        app.touch(['assets/icon.png']);
        Process.runSync('chmod', ['444', p.join(app.path, _generated)]);

        // Act
        final run = await app.assets();

        // Assert
        expect(run.exit, CommandExit.cannotWrite);
        expect(run.err, contains('Cannot write $_generated'));
        expect(unwrapped(app.read(_generated)), isNot(contains('icon')));
      },
      skip: Platform.isWindows ? 'chmod is not available' : false,
    );
  });
}
