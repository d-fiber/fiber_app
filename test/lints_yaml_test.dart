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
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

YamlMap _lints() =>
    loadYaml(File('lib/lints.yaml').readAsStringSync()) as YamlMap;

void main() {
  test('the plugin path leads to fiber_app_lints', () {
    // Arrange
    final plugin =
        (_lints()['plugins'] as YamlMap)['fiber_app_lints'] as YamlMap;

    // Act
    final pubspec = File(
      p.join('lib', plugin['path'] as String, 'pubspec.yaml'),
    );

    // Assert
    final name = (loadYaml(pubspec.readAsStringSync()) as YamlMap)['name'];
    expect(name, 'fiber_app_lints');
  });

  test('the include leads to the lint rules of the repository', () {
    // Arrange
    final include = _lints()['include'] as String;

    // Act
    final rules = File(p.join('lib', include));

    // Assert
    expect(
      p.normalize(rules.absolute.path),
      p.normalize(File('../../analysis_options.yaml').absolute.path),
    );
    expect(rules.existsSync(), isTrue);
  });

  test('the code of an app needs no doc comments', () {
    // Arrange
    final linter = _lints()['linter'] as YamlMap;

    // Act
    final rules = linter['rules'] as YamlMap;

    // Assert
    expect(rules['public_member_api_docs'], isFalse);
  });
}
