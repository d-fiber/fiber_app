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
  test('each builder names a factory of builder.dart and applies to apps', () {
    // Arrange
    final library = File('lib/builder.dart').readAsStringSync();

    // Act
    final own = _builders('build.yaml');

    // Assert
    expect(own.keys, unorderedEquals(['views', 'routes']));
    for (final name in own.keys) {
      final builder = own[name] as YamlMap;
      final factories = builder['builder_factories'] as YamlList;
      expect(builder['import'], 'package:fiber_app/builder.dart');
      expect(factories, hasLength(1));
      expect(library, contains('Builder ${factories.single}('));
      expect(builder['auto_apply'], 'dependents');
    }
  });

  test('the routes are written into the app, the views stay in cache', () {
    // Arrange
    final own = _builders('build.yaml');

    // Act
    final views = own['views'] as YamlMap;
    final routes = own['routes'] as YamlMap;

    // Assert
    expect(views['build_to'], 'cache');
    expect(routes['build_to'], 'source');
    expect(routes['build_extensions'], {
      r'$lib$': ['gen/app_routes.g.dart'],
    });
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
