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

@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';

import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../support/sdk_tools.dart';
import 'scenario_project.dart';

const String _generated = 'lib/gen/assets.g.dart';

/// An app holding the empty assets [files], paths under `assets/`.
ScenarioProject _appWith(List<String> files) => ScenarioProject.create()
  ..write(file: 'pubspec.yaml', text: 'name: a\n')
  ..touch([for (final file in files) 'assets/$file']);

/// A `GenAssetBinary` without Flutter, so that the generated file runs
/// as a plain Dart program.
const String _plainBinaryType = '''
final class GenAssetBinary {
  const GenAssetBinary(this.path);

  final String path;
}
''';

void main() {
  test('a folder named like its ancestors gets a getter at each level, '
      'its class named after its whole chain', () async {
    // Arrange
    final app = _appWith([
      'icons/home.png',
      'images/icons/star.png',
      'images/icons/icons/home.png',
      'images/icons/a/icons/home.png',
    ]);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(gettersOf(app.read(_generated)), [
      'static const _Icons icons = _Icons._();',
      'static const _Images images = _Images._();',
      "GenAssetImage get home => const GenAssetImage('assets/icons/home.png');",
      '_ImagesIcons get icons => const _ImagesIcons._();',
      '_ImagesIconsA get a => const _ImagesIconsA._();',
      '_ImagesIconsIcons get icons => const _ImagesIconsIcons._();',
      "GenAssetImage get star => const GenAssetImage('assets/images/icons/star.png');",
      '_ImagesIconsAIcons get icons => const _ImagesIconsAIcons._();',
      "GenAssetImage get home => const GenAssetImage('assets/images/icons/a/icons/home.png');",
      "GenAssetImage get home => const GenAssetImage('assets/images/icons/icons/home.png');",
    ]);
  });

  test('a/b/a/b/x.png is Assets.a.b.a.b.x, one class per level', () async {
    // Arrange
    final app = _appWith(['a/b/a/b/x.png']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _A a = _A._();',
      '_AB get b => const _AB._();',
      '_ABA get a => const _ABA._();',
      '_ABAB get b => const _ABAB._();',
      "GenAssetImage get x => const GenAssetImage('assets/a/b/a/b/x.png');",
    ]);
  });

  test('the same file name in two folders gives a getter in each', () async {
    // Arrange
    final app = _appWith(['images/logo.png', 'icons/logo.png']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Icons icons = _Icons._();',
      'static const _Images images = _Images._();',
      "GenAssetImage get logo => const GenAssetImage('assets/icons/logo.png');",
      "GenAssetImage get logo => const GenAssetImage('assets/images/logo.png');",
    ]);
  });

  test('ten folders x/ inside each other give ten classes, one more X '
      'at each level', () async {
    // Arrange
    final app = _appWith([
      'x/top.png',
      '${List.filled(10, 'x').join('/')}/deep.png',
    ]);

    // Act
    await app.assets();

    // Assert
    final generated = unwrapped(app.read(_generated));
    for (var depth = 1; depth <= 10; depth++) {
      expect(generated, contains('final class _${'X' * depth} {'));
    }
    expect(generated, isNot(contains('final class _${'X' * 11}')));
    expect(
      generated,
      contains(
        "GenAssetImage get deep => const GenAssetImage('assets/x/x/x/x/x/x/x/x/x/x/deep.png');",
      ),
    );
    expect(
      generated,
      contains(
        "GenAssetImage get top => const GenAssetImage('assets/x/top.png');",
      ),
    );
  });

  test('a folder named like its parent is reached twice by name', () async {
    // Arrange
    final app = _appWith(['images/b.png', 'images/images/a.png']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Images images = _Images._();',
      '_ImagesImages get images => const _ImagesImages._();',
      "GenAssetImage get b => const GenAssetImage('assets/images/b.png');",
      "GenAssetImage get a => const GenAssetImage('assets/images/images/a.png');",
    ]);
  });

  test('images/logo/ and images_logo/ keep their getters, the second class '
      'gets a number', () async {
    // Arrange
    final app = _appWith(['images/logo/a.png', 'images_logo/b.png']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Images images = _Images._();',
      'static const _ImagesLogo2 imagesLogo = _ImagesLogo2._();',
      '_ImagesLogo get logo => const _ImagesLogo._();',
      "GenAssetImage get a => const GenAssetImage('assets/images/logo/a.png');",
      "GenAssetImage get b => const GenAssetImage('assets/images_logo/b.png');",
    ]);
  });

  test('a group named like its folder is reached through both names, and '
      'a folder of the same class name gets a number', () async {
    // Arrange
    final app = _appWith([
      'icons/icons.png',
      'icons/icons.svg',
      'icons_icons/a.png',
    ]);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Icons icons = _Icons._();',
      'static const _IconsIcons2 iconsIcons = _IconsIcons2._();',
      '_IconsIcons get icons => const _IconsIcons._();',
      "GenAssetImage get png => const GenAssetImage('assets/icons/icons.png');",
      "GenAssetSvg get svg => const GenAssetSvg('assets/icons/icons.svg');",
      "GenAssetImage get a => const GenAssetImage('assets/icons_icons/a.png');",
    ]);
  });

  final collisions = <String, List<String>>{
    'images_logo/ and imagesLogo/': ['images_logo/a.png', 'imagesLogo/b.png'],
    'my-folder/ and My Folder/': ['my-folder/a.png', 'My Folder/b.png'],
    'é/ and e/': ['é/a.png', 'e/b.png'],
    'a+b/ and a-b/': ['a+b/a.png', 'a-b/b.png'],
    '@@@/ and 🎉/': ['@@@/a.png', '🎉/b.png'],
    'v1.2/ and v1_2/': ['v1.2/a.png', 'v1_2/b.png'],
    '_x/ and x/': ['_x/a.png', 'x/b.png'],
    'a folder logo_/ and a file logo without extension': [
      'logo_/a.png',
      'logo',
    ],
    'images/icons/ and images/icons.png beside images/iconsPng/': [
      'images/icons/a.png',
      'images/icons.png',
      'images/icons_png/b.png',
    ],
  };
  for (final MapEntry(key: kind, value: files) in collisions.entries) {
    test('$kind ask for one getter and stop the command', () async {
      // Arrange
      final app = _appWith(files);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.nameConflict);
      expect(run.err, contains('rename one of them'));
      expect(app.exists(_generated), isFalse);
      expect(app.read('pubspec.yaml'), 'name: a\n');
    });
  }

  test('a folder icons/ beside the group icons.png and icons.svg, deep in '
      'folders of the same name, stops the command', () async {
    // Arrange
    final app = _appWith([
      'icons/icons/icons.png',
      'icons/icons/icons.svg',
      'icons/icons/icons/a.png',
    ]);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.nameConflict);
    expect(
      run.err,
      'The folder assets/icons/icons/icons/ and the files '
      'assets/icons/icons/icons.png, assets/icons/icons/icons.svg would all '
      'be Assets.icons.icons.icons: rename the folder or the files.\n',
    );
  });

  test('Logo/ and logo/ stop the command on a case-sensitive disk', () async {
    // Arrange
    final app = _appWith(['Logo/a.png', 'logo/b.png']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.nameConflict);
    expect(
      run.err,
      'assets/Logo/ and assets/logo/ would all be Assets.logo: rename one '
      'of them.\n',
    );
  }, skip: isCaseSensitive ? false : 'the disk does not tell case apart');

  final folderGetters = <String, String>{
    'class/class/x.png': 'Assets.assetClass.assetClass.x',
    'new/new.png': 'Assets.assetNew.assetNew',
    'switch/x.png': 'Assets.assetSwitch.x',
    'assets/assets/x.png': 'Assets.assets.assets.x',
    'values/values.png': 'Assets.values.values',
    'toString/x.png': 'Assets.assetToString.x',
    'hashCode/x.png': 'Assets.assetHashCode.x',
    'runtimeType/x.png': 'Assets.assetRuntimeType.x',
    'all/all.png': 'Assets.assetAll.all',
    '1/1/x.png': 'Assets.asset1.asset1.x',
    '@@@/@@@/@@@.png': 'Assets.asset.asset.asset',
    'images/🎉/x.png': 'Assets.images.asset.x',
    'v1.2/v1.2.png': 'Assets.v12.v12',
    '__private/x.png': 'Assets.private.x',
  };
  for (final MapEntry(key: file, value: chain) in folderGetters.entries) {
    test('assets/$file is $chain', () async {
      // Arrange
      final app = _appWith([file]);
      final getters = chain.split('.').skip(1).toList();

      // Act
      await app.assets();

      // Assert
      final lines = gettersOf(app.read(_generated));
      expect(lines, hasLength(getters.length));
      for (final getter in getters) {
        expect(lines.any((line) => line.contains(' $getter ')), isTrue);
      }
      expect(lines.last, endsWith("('assets/$file');"));
    });
  }

  test('a name whose accent is stored apart from its letter, as macOS may '
      'write it, gives the getter of the same name written whole', () async {
    // Arrange
    final app = _appWith(['crème/crème.png']);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Creme creme = _Creme._();',
      "GenAssetImage get creme => const GenAssetImage('assets/crème/crème.png');",
    ]);
  });

  test('hidden folders and files are left out at every depth', () async {
    // Arrange
    final app = _appWith([
      '.git/x.png',
      '.DS_Store',
      'images/.DS_Store',
      'images/.hidden/x.png',
      'images/images/.images/x.png',
      'images/a.png',
    ]);

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Images images = _Images._();',
      "GenAssetImage get a => const GenAssetImage('assets/images/a.png');",
    ]);
    expect(app.read('pubspec.yaml'), contains('- assets/images/\n'));
    expect(app.read('pubspec.yaml'), isNot(contains('hidden')));
  });

  test('a variant folder inside folders of the same name serves the file '
      'right above it', () async {
    // Arrange
    final app = _appWith([
      'icons/icons/home.png',
      'icons/icons/2.0x/home.png',
      'icons/2.0x/icons/2.0x/home.png',
    ]);

    // Act
    final run = await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _Icons icons = _Icons._();',
      '_IconsIcons get icons => const _IconsIcons._();',
      "GenAssetImage get home => const GenAssetImage('assets/icons/icons/home.png');",
    ]);
    expect(
      app.read('pubspec.yaml'),
      'name: a\nflutter:\n  assets:\n    - assets/icons/icons/\n',
    );
    expect(
      run.err,
      'Warning: assets/icons/2.0x/icons/2.0x/home.png is in a sub-folder of '
      'a resolution variant folder, where Flutter never loads it: move it '
      'out.\n',
    );
  });

  test(
    'a file in a sub-folder of a variant folder is reported, not named',
    () async {
      // Arrange
      final app = _appWith([
        'images/icons/home.png',
        'images/2.0x/icons/home.png',
      ]);

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.success);
      expect(
        run.err,
        'Warning: assets/images/2.0x/icons/home.png is in a sub-folder of a '
        'resolution variant folder, where Flutter never loads it: move it '
        'out.\n',
      );
      expect(gettersOf(app.read(_generated)), [
        'static const _Images images = _Images._();',
        '_ImagesIcons get icons => const _ImagesIcons._();',
        "GenAssetImage get home => const GenAssetImage('assets/images/icons/home.png');",
      ]);
    },
  );

  test('a link named like an ancestor, to a folder out of the tree, is '
      'followed', () async {
    // Arrange
    final app = _appWith(['images/icons/a.png'])
      ..touch(['shared/images/b.png'])
      ..link(
        link: 'assets/images/icons/images',
        target: '../../../shared/images',
      );

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(gettersOf(app.read(_generated)), [
      'static const _Images images = _Images._();',
      '_ImagesIcons get icons => const _ImagesIcons._();',
      '_ImagesIconsImages get images => const _ImagesIconsImages._();',
      "GenAssetImage get a => const GenAssetImage('assets/images/icons/a.png');",
      "GenAssetImage get b => const GenAssetImage('assets/images/icons/images/b.png');",
    ]);
  });

  test(
    'a link named like its parent and pointing to it stops the command',
    () async {
      // Arrange
      final app = _appWith(['images/icons/a.png'])
        ..link(link: 'assets/images/icons/icons', target: '..');

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.invalidProject);
      expect(
        run.err,
        'The link assets/images/icons/icons/ points to a folder that holds it: '
        'remove the link.\n',
      );
      expect(app.exists(_generated), isFalse);
    },
  );

  test(
    'two sibling folders that link to each other stop the command',
    () async {
      // Arrange
      final app = _appWith(['a/x.png', 'b/y.png'])
        ..link(link: 'assets/a/b', target: '../b')
        ..link(link: 'assets/b/a', target: '../a');

      // Act
      final run = await app.assets();

      // Assert
      expect(run.exit, CommandExit.invalidProject);
      expect(run.err, contains('The link assets/a/b/a/ points to a folder'));
    },
  );

  test('two links to one folder give each its getter and its paths', () async {
    // Arrange
    final app = _appWith(['a/x.png'])
      ..link(link: 'assets/b', target: 'a')
      ..link(link: 'assets/c', target: 'a');

    // Act
    await app.assets();

    // Assert
    expect(gettersOf(app.read(_generated)), [
      'static const _A a = _A._();',
      'static const _B b = _B._();',
      'static const _C c = _C._();',
      "GenAssetImage get x => const GenAssetImage('assets/a/x.png');",
      "GenAssetImage get x => const GenAssetImage('assets/b/x.png');",
      "GenAssetImage get x => const GenAssetImage('assets/c/x.png');",
    ]);
  });

  test('the generated file does not depend on the order the files were '
      'made in', () async {
    // Arrange
    final files = [
      'icons/icons/home.png',
      'icons/icons.png',
      'icons/x/x.png',
      'icons/y.svg',
      'icons/y.png',
      'icons_icons/a.png',
      'images/logo/a.png',
      'images_logo/b.png',
      'a/b/a/b/x.png',
      'a_b/a.png',
    ];
    final first = _appWith(files);
    final second = _appWith(files.reversed.toList());

    // Act
    await first.assets();
    await second.assets();

    // Assert
    expect(second.read(_generated), first.read(_generated));
    expect(second.read('pubspec.yaml'), first.read('pubspec.yaml'));
  });

  test('generating twice over repeated names gives the same file', () async {
    // Arrange
    final app = _appWith([
      'icons/icons/icons/home.png',
      'icons/icons/home.png',
      'icons/home.png',
      'icons/icons.png',
      'icons/home.svg',
    ]);
    await app.assets();
    final generated = unwrapped(app.read(_generated));

    // Act
    await app.assets();

    // Assert
    expect(unwrapped(app.read(_generated)), generated);
  });

  test('every getter of repeated names compiles and gives the path of its '
      'file', () async {
    // Arrange
    final long = List.filled(12, 'long').join('_');
    final longGetter = 'long${'Long' * 11}';
    final paths = <String, String>{
      'Assets.icons.home': 'assets/icons/home.bin',
      'Assets.images.icons.star': 'assets/images/icons/star.bin',
      'Assets.images.icons.icons.home': 'assets/images/icons/icons/home.bin',
      'Assets.images.icons.a.icons.home':
          'assets/images/icons/a/icons/home.bin',
      'Assets.a.b.a.b.x': 'assets/a/b/a/b/x.bin',
      'Assets.aB.x': 'assets/a_b/x.bin',
      'Assets.x.x.x.x.x.x.x.x.x.x.deep': 'assets/x/x/x/x/x/x/x/x/x/x/deep.bin',
      'Assets.images.logo.a': 'assets/images/logo/a.bin',
      'Assets.imagesLogo.b': 'assets/images_logo/b.bin',
      'Assets.icons.icons.bin': 'assets/icons/icons.bin',
      'Assets.icons.icons.dat': 'assets/icons/icons.dat',
      'Assets.iconsIcons.a': 'assets/icons_icons/a.bin',
      'Assets.logo.a': 'assets/logo/a.bin',
      'Assets.logoBin': 'assets/logo.bin',
      'Assets.assetClass.assetClass.x': 'assets/class/class/x.bin',
      'Assets.assetNew.assetNew': 'assets/new/new.bin',
      'Assets.assets.assets.x': 'assets/assets/assets/x.bin',
      'Assets.values.values': 'assets/values/values.bin',
      'Assets.assetToString.assetHashCode.assetRuntimeType':
          'assets/toString/hashCode/runtimeType.bin',
      'Assets.assetAll.all': 'assets/all/all.bin',
      'Assets.asset1.asset1.x': 'assets/1/1/x.bin',
      'Assets.asset.asset.asset': 'assets/@@@/@@@/@@@.bin',
      'Assets.images.asset.x': 'assets/images/🎉/x.bin',
      'Assets.v12.v12': 'assets/v1.2/v1.2.bin',
      'Assets.creme.creme': 'assets/crème/crème.bin',
      'Assets.$longGetter.$longGetter.$longGetter':
          'assets/$long/$long/$long.bin',
    };
    final app = ScenarioProject.create()
      ..write(
        file: 'pubspec.yaml',
        text: 'name: a\nenvironment:\n  sdk: ">=3.0.0 <4.0.0"\n',
      )
      ..touch([...paths.values, 'assets/images/icons/a/2.0x/x.bin'])
      ..write(file: 'lib/binary.dart', text: _plainBinaryType)
      ..write(
        file: 'bin/paths.dart',
        text:
            "import '../lib/gen/assets.g.dart';\n\n"
            'void main() {\n'
            '  for (final file in [\n'
            '${[for (final chain in paths.keys) '    $chain,\n'].join()}'
            '  ]) {\n'
            '    print(file.path);\n'
            '  }\n'
            '}\n',
      );
    await app.assets(['--import', 'package:a/binary.dart']);
    await Process.run(dartTool, [
      'pub',
      'get',
      '--offline',
    ], workingDirectory: app.path);

    // Act
    final analysis = await Process.run(dartTool, [
      'analyze',
      '--fatal-infos',
      app.path,
    ]);
    final run = await Process.run(dartTool, [
      p.join(app.path, 'bin', 'paths.dart'),
    ], stdoutEncoding: utf8);

    // Assert
    expect(
      analysis.stdout,
      contains('No issues found'),
      reason: '${analysis.stdout}',
    );
    expect(run.stdout, '${paths.values.join('\n')}\n', reason: '${run.stderr}');
  });

  test(
    'unused tells apart the files that share a name at several depths',
    () async {
      // Arrange
      final app =
          _appWith([
            'icons/home.png',
            'images/icons/star.png',
            'images/icons/icons/home.png',
            'images/icons/a/icons/home.png',
          ])..write(
            file: 'lib/main.dart',
            text: 'final a = [Assets.icons, Assets.images.icons.icons.home];\n',
          );
      await app.assets();

      // Act
      final run = await app.unused();

      // Assert
      expect(
        run.out,
        '2 unused assets:\n'
        '  assets/images/icons/star.png\n'
        '  assets/images/icons/a/icons/home.png\n',
      );
    },
  );

  test('clean renames the getter of the group it broke up, not the group '
      'of the same name deeper', () async {
    // Arrange
    final app =
        _appWith([
          'icons/icons.png',
          'icons/icons.svg',
          'images/icons/icons.png',
          'images/icons/icons.svg',
        ])..write(
          file: 'lib/main.dart',
          text:
              'final a = [Assets.icons.icons.png, '
              'Assets.images.icons.icons.png, Assets.images.icons.icons.svg];\n',
        );
    await app.assets();

    // Act
    final run = await app.clean(arguments: ['--yes']);

    // Assert
    expect(run.exit, CommandExit.success);
    expect(
      run.out,
      contains('Assets.icons.icons.png becomes Assets.icons.icons'),
    );
    expect(
      app.read('lib/main.dart'),
      'final a = [Assets.icons.icons, '
      'Assets.images.icons.icons.png, Assets.images.icons.icons.svg];\n',
    );
    expect(app.exists('assets/icons/icons.svg'), isFalse);
  });

  test('clean gives a file its plain getter back when the folder of its '
      'name goes, only at the depth it went', () async {
    // Arrange
    final app =
        _appWith([
          'icons/icons.png',
          'icons/icons/old.png',
          'images/icons/icons.png',
          'images/icons/icons/fresh.png',
        ])..write(
          file: 'lib/main.dart',
          text:
              'final a = [Assets.icons.iconsPng, Assets.images.icons.iconsPng, '
              'Assets.images.icons.icons.fresh];\n',
        );
    await app.assets();

    // Act
    final run = await app.clean(arguments: ['--yes']);

    // Assert
    expect(run.exit, CommandExit.success);
    expect(
      app.read('lib/main.dart'),
      'final a = [Assets.icons.icons, Assets.images.icons.iconsPng, '
      'Assets.images.icons.icons.fresh];\n',
    );
    expect(app.exists('assets/icons/icons'), isFalse);
    expect(
      gettersOf(app.read(_generated)),
      contains(
        "GenAssetImage get icons => const GenAssetImage('assets/icons/icons.png');",
      ),
    );
  });
}
