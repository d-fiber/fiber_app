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

import 'package:fiber_app/src/tooling/assets/generation/assets_source.dart';
import 'package:fiber_app/src/tooling/assets/input/runtime_import.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/temporary_app.dart';

/// The source generated for an app holding the empty files [paths],
/// importing the typed assets from [runtimeImport].
String _sourceOf(
  List<String> paths, {
  String runtimeImport = fiberAppLibrary,
}) => assetsSourceOf(
  root: readAssetTree(project: appWith(paths), root: 'assets'),
  runtimeImport: runtimeImport,
);

void main() {
  test('writes a class per group with a documented getter per extension', () {
    // Arrange
    final paths = [
      'assets/logo.png',
      'assets/logo.svg',
      'assets/images/logo.png',
      'assets/images/logo.svg',
      'assets/images/icon.png',
    ];

    // Act
    final code = _sourceOf(paths);

    // Assert
    expect(
      code,
      contains(
        '  /// assets/logo.png, assets/logo.svg\n'
        '  static const _Logo logo = _Logo._();\n',
      ),
    );
    expect(
      code,
      contains(
        '  /// assets/images/logo.png, assets/images/logo.svg\n'
        '  _ImagesLogo get logo => const _ImagesLogo._();\n',
      ),
    );
    expect(
      code,
      contains(
        '/// assets/images/logo.png, assets/images/logo.svg, by extension.\n'
        'final class _ImagesLogo {\n'
        '  const _ImagesLogo._();\n'
        '\n'
        '  /// assets/images/logo.png\n'
        "  GenAssetImage get png => const GenAssetImage('assets/images/logo.png');\n"
        '\n'
        '  /// assets/images/logo.svg\n'
        "  GenAssetSvg get svg => const GenAssetSvg('assets/images/logo.svg');\n"
        '}\n',
      ),
    );
    expect(
      code,
      contains(
        "GenAssetImage get icon => const GenAssetImage('assets/images/icon.png');",
      ),
    );
    expect(
      code,
      contains(
        '  static const List<String> all = [\n'
        "    'assets/logo.png',\n"
        "    'assets/logo.svg',\n"
        "    'assets/images/icon.png',\n"
        "    'assets/images/logo.png',\n"
        "    'assets/images/logo.svg',\n"
        '  ];\n',
      ),
    );
  });

  test('gives each known kind of file its typed asset', () {
    // Arrange
    final paths = [
      'assets/a.png',
      'assets/b.JPG',
      'assets/c.jpeg',
      'assets/d.webp',
      'assets/e.gif',
      'assets/f.bmp',
      'assets/g.wbmp',
      'assets/h.svg',
      'assets/i.json',
      'assets/j.csv',
      'assets/k.tsv',
      'assets/l.txt',
      'assets/m.md',
      'assets/n.yaml',
      'assets/o.yml',
      'assets/p.xml',
      'assets/q.html',
      'assets/r.htm',
    ];

    // Act
    final code = _sourceOf(paths);

    // Assert
    expect(
      code,
      contains("static const GenAssetImage a = GenAssetImage('assets/a.png');"),
    );
    expect(
      code,
      contains("static const GenAssetImage b = GenAssetImage('assets/b.JPG');"),
    );
    for (final name in ['c', 'd', 'e', 'f', 'g']) {
      expect(code, contains('static const GenAssetImage $name = '));
    }
    expect(
      code,
      contains("static const GenAssetSvg h = GenAssetSvg('assets/h.svg');"),
    );
    expect(
      code,
      contains(
        "static const GenAssetJsonFile i = GenAssetJsonFile('assets/i.json');",
      ),
    );
    expect(
      code,
      contains(
        "static const GenAssetCsvFile j = GenAssetCsvFile('assets/j.csv');",
      ),
    );
    expect(
      code,
      contains(
        'static const GenAssetCsvFile k = GenAssetCsvFile(\n'
        "    'assets/k.tsv',\n"
        '    delimiter: GenAssetCsvDelimiter.tab,\n'
        '  );',
      ),
    );
    for (final name in ['l', 'm', 'n', 'o', 'p', 'q', 'r']) {
      expect(code, contains('static const GenAssetTextFile $name = '));
    }
  });

  test('gives the bytes of a file no other kind claims, and of a sound', () {
    // Arrange
    final paths = [
      'assets/intro.mp4',
      'assets/media/click.mp3',
      'assets/media/guide.pdf',
      'assets/media/README',
    ];

    // Act
    final code = _sourceOf(paths);

    // Assert
    expect(
      code,
      contains(
        "static const GenAssetBinary intro = GenAssetBinary('assets/intro.mp4');",
      ),
    );
    expect(
      code,
      contains(
        "GenAssetAudio get click => const GenAssetAudio('assets/media/click.mp3');",
      ),
    );
    expect(
      code,
      contains(
        "GenAssetBinary get guide => const GenAssetBinary('assets/media/guide.pdf');",
      ),
    );
    expect(
      code,
      contains(
        "GenAssetBinary get readme => const GenAssetBinary('assets/media/README');",
      ),
    );
    expect(code, isNot(contains('String get')));
    expect(code, isNot(contains('allImages')));
  });

  test('types every file of a group by its own extension', () {
    // Arrange
    final paths = ['assets/intro.mp4', 'assets/intro.png'];

    // Act
    final code = _sourceOf(paths);

    // Assert
    expect(
      code,
      contains(
        "GenAssetBinary get mp4 => const GenAssetBinary('assets/intro.mp4');",
      ),
    );
    expect(
      code,
      contains(
        "GenAssetImage get png => const GenAssetImage('assets/intro.png');",
      ),
    );
  });

  test('imports the typed assets from the library it is given', () {
    // Arrange
    final paths = ['assets/logo.png'];

    // Act
    final code = _sourceOf(paths, runtimeImport: 'package:design/design.dart');

    // Assert
    expect(
      code,
      contains(
        '// ignore_for_file: type=lint\n'
        '\n'
        "import 'package:design/design.dart';\n"
        '\n'
        '/// The assets of the app',
      ),
    );
  });

  test('lists every image, and only the images, in allImages', () {
    // Arrange
    final paths = [
      'assets/logo.png',
      'assets/logo.svg',
      'assets/data/a.json',
      'assets/images/b.jpg',
    ];

    // Act
    final code = _sourceOf(paths);

    // Assert
    expect(
      code,
      contains(
        '  static const List<GenAssetImage> allImages = [\n'
        "    GenAssetImage('assets/logo.png'),\n"
        "    GenAssetImage('assets/images/b.jpg'),\n"
        '  ];\n',
      ),
    );
  });

  test('wraps a long typed getter as dart format does', () {
    // Arrange
    final paths = ['assets/illustrations/onboarding/welcome_screen.png'];

    // Act
    final code = _sourceOf(paths);

    // Assert
    expect(
      code,
      contains(
        '  GenAssetImage get welcomeScreen =>\n'
        "      const GenAssetImage('assets/illustrations/onboarding/welcome_screen.png');\n",
      ),
    );
  });
}
