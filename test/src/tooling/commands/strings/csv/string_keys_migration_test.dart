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

import 'package:fiber_app/src/tooling/commands/strings/csv/string_keys_migration.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

const String _path = 'lib/src/common/strings/strings.csv';

/// A new app folder, holding [csv] as its strings file when given.
Directory _appWith(String? csv) {
  final app = Directory.systemTemp.createTempSync('string_keys_migration_test');
  addTearDown(() => app.deleteSync(recursive: true));
  if (csv != null) {
    File(p.join(app.path, _path))
      ..createSync(recursive: true)
      ..writeAsStringSync(csv);
  }
  return app;
}

void main() {
  test('writes the keys of the strings file in snake_case', () {
    // Arrange
    final app = _appWith('group;id;en\nauth;signIn;Sign in\nsignUp;title;Sign up\n');

    // Act
    final isChanged = StringKeysMigration(app).run();

    // Assert
    expect(isChanged, isTrue);
    expect(
      File(p.join(app.path, _path)).readAsStringSync(),
      'group;id;en\nauth;sign_in;Sign in\nsign_up;title;Sign up\n',
    );
  });

  test('leaves a strings file already in snake_case', () {
    // Arrange
    final app = _appWith('group;id;en\nauth;sign_in;Sign in\n');

    // Act
    final isChanged = StringKeysMigration(app).run();

    // Assert
    expect(isChanged, isFalse);
  });

  test('leaves an app without a strings file', () {
    // Arrange
    final app = _appWith(null);

    // Act
    final isChanged = StringKeysMigration(app).run();

    // Assert
    expect(isChanged, isFalse);
  });

  test('leaves a strings file whose quoting is broken', () {
    // Arrange
    final app = _appWith('group;id;en\nauth;signIn;"Sign in\n');

    // Act
    final isChanged = StringKeysMigration(app).run();

    // Assert
    expect(isChanged, isFalse);
  });
}
