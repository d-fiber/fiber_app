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

import 'package:fiber_app/src/tooling/assets/pubspec/missing_assets_removal.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/temporary_app.dart';

void main() {
  test('removes the pubspec lines of what no longer exists, comments kept', () {
    // Arrange
    final app = appWith(['assets/images/logo.png']);
    const yaml = '''
flutter:
  assets:
    # the images
    - assets/images/
    - assets/old/
    - assets/readme.txt
    - packages/other/x.png
''';

    // Act
    final cleanup = removeMissingAssets(
      yaml: yaml,
      project: app,
      root: 'assets',
    );

    // Assert
    expect(cleanup.removed, ['assets/old/', 'assets/readme.txt']);
    expect(cleanup.yaml, contains('# the images'));
    expect(declaredAssets(cleanup.yaml), {
      'assets/images/',
      'packages/other/x.png',
    });
  });

  test('removes the assets key when nothing is left', () {
    // Arrange
    final app = appWith(['assets/.keep']);
    const yaml = 'flutter:\n  assets:\n    - assets/old/\n';

    // Act
    final cleanup = removeMissingAssets(
      yaml: yaml,
      project: app,
      root: 'assets',
    );

    // Assert
    expect(declaredAssets(cleanup.yaml), isEmpty);
    expect(cleanup.yaml, isNot(contains('assets:')));
  });

  test('removes the fonts and the shaders whose file is gone, and a family '
      'left empty', () {
    // Arrange
    final app = appWith([
      'assets/fonts/Inter-Regular.ttf',
      'assets/shaders/blur.frag',
    ]);
    const yaml = '''
flutter:
  fonts:
    - family: Inter
      fonts:
        - asset: assets/fonts/Inter-Regular.ttf
        - asset: assets/fonts/Inter-Bold.ttf
          weight: 700
    - family: Old
      fonts:
        - asset: assets/fonts/Old.ttf
  shaders:
    - assets/shaders/blur.frag
    - assets/shaders/ripple.frag
''';

    // Act
    final cleanup = removeMissingAssets(
      yaml: yaml,
      project: app,
      root: 'assets',
    );

    // Assert
    expect(cleanup.removed, [
      'assets/fonts/Inter-Bold.ttf',
      'assets/fonts/Old.ttf',
      'assets/shaders/ripple.frag',
    ]);
    expect(declaredFontFamilies(cleanup.yaml), {
      'assets/fonts/Inter-Regular.ttf': 'Inter',
    });
    expect(declaredShaders(cleanup.yaml), {'assets/shaders/blur.frag'});
  });

  test('removes the fonts and shaders keys when nothing is left', () {
    // Arrange
    final app = appWith(['assets/logo.png']);
    const yaml =
        'flutter:\n  fonts:\n    - family: Old\n      fonts:\n'
        '        - asset: assets/fonts/Old.ttf\n'
        '  shaders:\n    - assets/shaders/old.frag\n';

    // Act
    final cleanup = removeMissingAssets(
      yaml: yaml,
      project: app,
      root: 'assets',
    );

    // Assert
    expect(cleanup.yaml, 'flutter:\n  {}\n');
  });
}
