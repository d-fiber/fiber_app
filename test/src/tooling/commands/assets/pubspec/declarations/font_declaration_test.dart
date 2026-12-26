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

import 'package:fiber_app/src/tooling/commands/assets/pubspec/declarations/font_declaration.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../assets/scenarios/scenario_project.dart';
import '../../../../../../assets/support/fixtures.dart';

/// The assets folder of an app holding the Poppins fixtures and an empty
/// `Inter-BoldItalic.ttf`.
AssetFolder _fonts() {
  final app = ScenarioProject.create()
    ..write(file: 'pubspec.yaml', text: 'name: shop\n')
    ..writeBytes(file: 'assets/fonts/Poppins-Regular.ttf', bytes: fixtureBytes('fonts/Poppins-Regular.ttf'))
    ..writeBytes(
      file: 'assets/fonts/Poppins-SemiBoldItalic.ttf',
      bytes: fixtureBytes('fonts/Poppins-SemiBoldItalic.ttf'),
    )
    ..touch(['assets/fonts/Inter-BoldItalic.ttf']);
  return readAssetTree(project: app.path, root: 'assets');
}

void main() {
  test('declares each family with the weight and the style of its files', () {
    // Arrange
    final root = _fonts();
    const yaml = 'name: shop\n';

    // Act
    final declared = declareFonts(
      yaml: yaml,
      fonts: undeclaredFonts(root: root, yaml: yaml),
    );

    // Assert
    expect(
      declared,
      'name: shop\n'
      'flutter:\n'
      '  fonts:\n'
      '    - family: Inter\n'
      '      fonts:\n'
      '        - asset: assets/fonts/Inter-BoldItalic.ttf\n'
      '          weight: 700\n'
      '          style: italic\n'
      '    - family: Poppins\n'
      '      fonts:\n'
      '        - asset: assets/fonts/Poppins-Regular.ttf\n'
      '        - asset: assets/fonts/Poppins-SemiBoldItalic.ttf\n'
      '          weight: 600\n'
      '          style: italic\n',
    );
  });

  test('adds a font to the family of its name, after the fonts declared '
      'by hand, and leaves those alone', () {
    // Arrange
    final root = _fonts();
    const yaml =
        'name: shop # the app\n'
        'flutter:\n'
        '  uses-material-design: true\n'
        '  fonts:\n'
        '    - family: Poppins\n'
        '      fonts:\n'
        '        - asset: assets/fonts/Poppins-Regular.ttf # by hand\n'
        '    - family: Display\n'
        '      fonts:\n'
        '        - asset: assets/fonts/Inter-BoldItalic.ttf\n';

    // Act
    final declared = declareFonts(
      yaml: yaml,
      fonts: undeclaredFonts(root: root, yaml: yaml),
    );

    // Assert
    expect(
      declared,
      'name: shop # the app\n'
      'flutter:\n'
      '  uses-material-design: true\n'
      '  fonts:\n'
      '    - family: Poppins\n'
      '      fonts:\n'
      '        - asset: assets/fonts/Poppins-Regular.ttf # by hand\n'
      '        - asset: assets/fonts/Poppins-SemiBoldItalic.ttf\n'
      '          weight: 600\n'
      '          style: italic\n'
      '    - family: Display\n'
      '      fonts:\n'
      '        - asset: assets/fonts/Inter-BoldItalic.ttf\n',
    );
  });

  test('declares nothing twice', () {
    // Arrange
    final root = _fonts();
    final once = declareFonts(
      yaml: 'name: shop\n',
      fonts: undeclaredFonts(root: root, yaml: 'name: shop\n'),
    );

    // Act
    final missing = undeclaredFonts(root: root, yaml: once);
    final twice = declareFonts(yaml: once, fonts: missing);

    // Assert
    expect(missing, isEmpty);
    expect(twice, once);
  });
}
