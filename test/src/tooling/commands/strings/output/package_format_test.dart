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

import 'package:fiber_app/src/tooling/commands/strings/output/package_format.dart';
import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

/// The generated file of a new package whose `pubspec.yaml` holds
/// [pubspec].
String _outputOf(String pubspec) {
  final package = Directory.systemTemp.createTempSync('package_format_test').path;
  addTearDown(() => Directory(package).deleteSync(recursive: true));
  File(p.join(package, 'pubspec.yaml')).writeAsStringSync(pubspec);
  return p.join(package, 'lib', 'gen', 'app', 'strings.g.dart');
}

void main() {
  test('an app that depends on fiber_app sees format through fiber_app', () async {
    // Arrange
    final output = _outputOf('name: shop\ndependencies:\n  fiber_app: ^10.0.0\n  intl: any\n');

    // Act
    final library = await formatLibraryFor(output);

    // Assert
    expect(library, FormatLibrary.fiberApp);
  });

  test('a package that does not depend on fiber_app writes no format', () async {
    // Arrange
    final output = _outputOf('name: shop\ndependencies:\n  intl: any\n');

    // Act
    final library = await formatLibraryFor(output);

    // Assert
    expect(library, FormatLibrary.none);
  });

  test('a pubspec with no dependencies, not a map, or not YAML writes no format', () async {
    // Arrange
    final withoutDependencies = _outputOf('name: shop\n');
    final notAMap = _outputOf('- shop\n');
    final notYaml = _outputOf('name: [shop\n');

    // Act
    final libraries = [
      await formatLibraryFor(withoutDependencies),
      await formatLibraryFor(notAMap),
      await formatLibraryFor(notYaml),
    ];

    // Assert
    expect(libraries, everyElement(FormatLibrary.none));
  });

  test('a pubspec that cannot be read writes no format', () async {
    // Arrange
    final output = _outputOf('name: shop\ndependencies:\n  fiber_app: ^10.0.0\n');
    final pubspec = p.join(p.dirname(p.dirname(p.dirname(p.dirname(output)))), 'pubspec.yaml');
    Process.runSync('chmod', ['000', pubspec]);
    addTearDown(() => Process.runSync('chmod', ['644', pubspec]));

    // Act
    final library = await formatLibraryFor(output);

    // Assert
    expect(library, FormatLibrary.none);
  }, skip: Platform.isWindows ? 'chmod is not available' : false);
}
