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

import 'package:fiber_app/src/tooling/assets/pubspec/shader_declaration.dart';
import 'package:fiber_app_lints/assets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../assets/support/temporary_app.dart';

void main() {
  test('declares the shaders the pubspec misses, once', () {
    // Arrange
    final root = readAssetTree(
      project: appWith([
        'assets/shaders/ripple.frag',
        'assets/shaders/blur.frag',
      ]),
      root: 'assets',
    );
    const yaml =
        'name: shop\nflutter:\n  shaders:\n    - assets/shaders/blur.frag\n';

    // Act
    final once = declareShaders(
      yaml: yaml,
      shaders: undeclaredShaders(root: root, yaml: yaml),
    );
    final missingAfter = undeclaredShaders(root: root, yaml: once);

    // Assert
    expect(
      once,
      'name: shop\nflutter:\n  shaders:\n    - assets/shaders/blur.frag\n'
      '    - assets/shaders/ripple.frag\n',
    );
    expect(missingAfter, isEmpty);
  });

  test('creates the flutter key at the end when there is none', () {
    // Arrange
    const yaml = 'name: shop\r\n';

    // Act
    final declared = declareShaders(
      yaml: yaml,
      shaders: ['assets/shaders/ripple.frag'],
    );

    // Assert
    expect(
      declared,
      'name: shop\r\nflutter:\r\n  shaders:\r\n'
      '    - assets/shaders/ripple.frag\r\n',
    );
  });
}
