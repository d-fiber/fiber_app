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

import 'package:flutter_test/flutter_test.dart';
import 'package:yaml/yaml.dart';

YamlMap _builders(String path) =>
    (loadYaml(File(path).readAsStringSync()) as YamlMap)['builders'] as YamlMap;

void main() {
  test('each builder reuses the factory and the outputs of navigator', () {
    // Arrange
    final navigator = _builders('../../packages/app/gen/navigator/build.yaml');

    // Act
    final own = _builders('build.yaml');

    // Assert
    expect(own.keys, unorderedEquals(navigator.keys));
    for (final name in navigator.keys) {
      final mine = own[name] as YamlMap;
      final theirs = navigator[name] as YamlMap;
      expect(mine['import'], theirs['import']);
      expect(mine['builder_factories'], theirs['builder_factories']);
      expect(mine['build_extensions'], theirs['build_extensions']);
      expect(mine['auto_apply'], 'dependents');
      expect(mine['build_to'], theirs['build_to']);
    }
  });

  test('the collector runs before the routes of this package', () {
    // Arrange
    final own = _builders('build.yaml');

    // Act
    final views = own['views'] as YamlMap;

    // Assert
    expect(views['runs_before'], ['fiber_app|routes']);
  });
}
