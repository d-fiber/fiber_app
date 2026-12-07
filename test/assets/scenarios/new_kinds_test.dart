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

import '../support/fixtures.dart';
import 'scenario_project.dart';

/// The generated file of every scenario.
const String _generated = 'lib/gen/assets.g.dart';

/// An app holding two Poppins fonts, a shader and an image.
ScenarioProject _appWithFontsAndShader({String pubspec = 'name: shop\n'}) =>
    ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: pubspec)
      ..writeBytes(
        file: 'assets/fonts/Poppins-Regular.ttf',
        bytes: fixtureBytes('fonts/Poppins-Regular.ttf'),
      )
      ..writeBytes(
        file: 'assets/fonts/Poppins-Bold.ttf',
        bytes: fixtureBytes('fonts/Poppins-Bold.ttf'),
      )
      ..touch(['assets/shaders/ripple.frag', 'assets/images/logo.png']);

void main() {
  test('assets declares the fonts and the shaders, once', () async {
    // Arrange
    final app = _appWithFontsAndShader();

    // Act
    final first = await app.assets();
    final pubspecAfterFirst = app.read('pubspec.yaml');
    final second = await app.assets();

    // Assert
    expect(first.exit, CommandExit.success);
    expect(
      pubspecAfterFirst,
      'name: shop\n'
      'flutter:\n'
      '  assets:\n'
      '    - assets/images/\n'
      '  fonts:\n'
      '    - family: Poppins\n'
      '      fonts:\n'
      '        - asset: assets/fonts/Poppins-Bold.ttf\n'
      '          weight: 700\n'
      '        - asset: assets/fonts/Poppins-Regular.ttf\n'
      '  shaders:\n'
      '    - assets/shaders/ripple.frag\n',
    );
    expect(
      first.out,
      contains(
        '  - assets/fonts/Poppins-Bold.ttf (font Poppins 700)\n'
        '  - assets/fonts/Poppins-Regular.ttf (font Poppins 400)\n'
        '  - assets/shaders/ripple.frag (shader)\n',
      ),
    );
    expect(second.out, contains('Every asset is already in pubspec.yaml'));
    expect(app.read('pubspec.yaml'), pubspecAfterFirst);
    expect(
      gettersOf(app.read(_generated)),
      containsAll([
        "GenAssetFont get poppins => const GenAssetFont('Poppins');",
        "GenAssetShader get ripple => const GenAssetShader('assets/shaders/ripple.frag');",
      ]),
    );
  });

  test('assets stops on a shader under a folder of assets:, writing '
      'nothing', () async {
    // Arrange
    const pubspec = 'name: shop\nflutter:\n  assets:\n    - assets/shaders/\n';
    final app = _appWithFontsAndShader(pubspec: pubspec);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.invalidProject);
    expect(run.err, contains('Remove the line assets/shaders/'));
    expect(app.exists(_generated), isFalse);
    expect(app.read('pubspec.yaml'), pubspec);
  });

  test('assets gives a Rive file its bytes, without a warning', () async {
    // Arrange
    final app = ScenarioProject.create()
      ..write(file: 'pubspec.yaml', text: 'name: shop\n')
      ..touch(['assets/anims/hero.riv']);

    // Act
    final run = await app.assets();

    // Assert
    expect(run.exit, CommandExit.success);
    expect(run.err, isEmpty);
    expect(
      gettersOf(app.read(_generated)),
      contains(
        "GenAssetBinary get hero => const GenAssetBinary('assets/anims/hero.riv');",
      ),
    );
  });

  test('unused counts a font used by its family name or its getter, and a '
      'shader by its getter', () async {
    // Arrange
    final app = _appWithFontsAndShader()
      ..writeBytes(
        file: 'assets/fonts/extra/Poppins-SemiBoldItalic.ttf',
        bytes: fixtureBytes('fonts/Poppins-SemiBoldItalic.ttf'),
      )
      ..touch(['assets/fonts/Inter-Regular.ttf', 'assets/shaders/blur.frag']);
    await app.assets();
    app.write(
      file: 'lib/main.dart',
      text:
          "const family = 'Poppins';\n"
          'final shader = Assets.shaders.ripple;\n'
          'final logo = Assets.images.logo;\n',
    );

    // Act
    final run = await app.unused();

    // Assert
    expect(
      run.out,
      '2 unused assets:\n'
      '  assets/fonts/Inter-Regular.ttf\n'
      '  assets/shaders/blur.frag\n',
    );
  });

  test('clean deletes an unused font and its line in fonts:', () async {
    // Arrange
    final app = _appWithFontsAndShader()
      ..touch(['assets/fonts/Inter-Regular.ttf']);
    await app.assets();
    app.write(
      file: 'lib/main.dart',
      text:
          'final style = Assets.fonts.poppins.style();\n'
          'final shader = Assets.shaders.ripple;\n'
          'final logo = Assets.images.logo;\n',
    );

    // Act
    final run = await app.clean(arguments: ['--yes']);

    // Assert
    expect(run.exit, CommandExit.success);
    expect(app.exists('assets/fonts/Inter-Regular.ttf'), isFalse);
    expect(app.read('pubspec.yaml'), isNot(contains('Inter')));
    expect(app.read('pubspec.yaml'), contains('Poppins-Bold.ttf'));
    expect(app.read(_generated), isNot(contains('Inter')));
  });
}
