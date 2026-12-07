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

import 'package:fiber_app/src/assets/pubspec/editing/asset_declaration.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/temporary_app.dart';

void main() {
  const pubspec = '''
name: demo

flutter:
  # keep me
  uses-material-design: true
  assets:
    - assets/data/
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter.ttf
''';

  test('finds the folders missing, fonts aside', () {
    // Arrange
    final root = readAssetTree(
      project: appWith([
        'assets/data/config.json',
        'assets/images/logo.png',
        'assets/images/icons/home.png',
        'assets/fonts/Inter.ttf',
      ]),
      root: 'assets',
    );

    // Act
    final missing = undeclaredAssetEntries(root: root, yaml: pubspec);

    // Assert
    expect(missing, ['assets/images/', 'assets/images/icons/']);
  });

  test('adds the folders under flutter: assets: and keeps the comments', () {
    // Arrange
    const folders = ['assets/images/'];

    // Act
    final yaml = declareAssetEntries(yaml: pubspec, entries: folders);

    // Assert
    expect(yaml, contains('# keep me'));
    expect(declaredAssets(yaml), {'assets/data/', 'assets/images/'});
  });

  test('creates flutter: assets: when the pubspec has none', () {
    // Arrange
    const bare = 'name: demo\n';

    // Act
    final yaml = declareAssetEntries(yaml: bare, entries: ['assets/']);

    // Assert
    expect(declaredAssets(yaml), {'assets/'});
  });

  test('declares one by one the other files of a folder that holds fonts '
      'or shaders, and leaves out a folder of fonts only', () {
    // Arrange
    final root = readAssetTree(
      project: appWith([
        'assets/fonts/Inter-Bold.ttf',
        'assets/effects/ripple.frag',
        'assets/effects/noise.png',
      ]),
      root: 'assets',
    );

    // Act
    final missing = undeclaredAssetEntries(root: root, yaml: 'name: a\n');

    // Assert
    expect(missing, ['assets/effects/noise.png']);
  });

  test('stops on a folder of assets: that holds a shader', () {
    // Arrange
    final root = readAssetTree(
      project: appWith(['assets/effects/ripple.frag']),
      root: 'assets',
    );
    const yaml = 'name: a\nflutter:\n  assets:\n    - assets/effects/\n';

    // Act
    void check() => checkShadersOutsideAssets(root: root, yaml: yaml);

    // Assert
    expect(
      check,
      throwsA(
        isA<ShaderDeclaredAsAsset>()
            .having((error) => error.entry, 'entry', 'assets/effects/')
            .having(
              (error) => error.shader,
              'shader',
              'assets/effects/ripple.frag',
            ),
      ),
    );
  });
}
