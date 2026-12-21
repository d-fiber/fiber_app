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

import 'package:fiber_app/src/tooling/strings/csv/strings_csv.dart';
import 'package:fiber_app/src/tooling/strings/errors/command_failure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

const String _csv = 'group;id;en\ncommon;next;Next\n';

const String _message =
    'lib/src/common/strings.csv is the former place of the texts of an app '
    'and is no longer read: move it from the app folder with mkdir -p '
    'lib/src/common/strings && git mv lib/src/common/strings.csv '
    'lib/src/common/strings/strings.csv';

/// A new app folder holding [files], each path from the app folder.
String _appWith(Map<String, String> files) {
  final app = Directory.systemTemp.createTempSync('strings_csv_test').path;
  addTearDown(() => Directory(app).deleteSync(recursive: true));
  for (final MapEntry(key: path, value: content) in files.entries) {
    File(p.join(app, path))
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
  }
  return app;
}

void main() {
  test('a strings file whose keys are not in snake_case is refused with the form to write', () async {
    // Arrange
    final app = _appWith({'lib/src/common/strings/strings.csv': 'group;id;en\nauth;signIn;Sign in\n'});

    // Act
    Future<void> read() => StringsCsv.read(project: app, path: 'lib/src/common/strings/strings.csv');

    // Assert
    await expectLater(
      read,
      throwsA(isA<MistakeInCsvFile>().having((error) => error.mistake.message, 'message', contains('"sign_in"'))),
    );
  });

  test('reads the CSV file at its place in the app', () async {
    // Arrange
    final app = _appWith({'lib/src/common/strings/strings.csv': _csv});

    // Act
    final csv = await StringsCsv.read(project: app, path: 'lib/src/common/strings/strings.csv');

    // Assert
    expect(csv.text, _csv);
  });

  test('refuses the CSV file at the former place, with the git mv', () async {
    // Arrange
    final app = _appWith({'lib/src/common/strings.csv': _csv});
    final former = p.join(app, 'lib/src/common/strings.csv');

    // Act
    final read = StringsCsv.read(project: '.', path: former);

    // Assert
    await expectLater(
      read,
      throwsA(isA<CsvAtFormerPlace>().having((failure) => failure.lines, 'lines', ['$former: $_message'])),
    );
  });

  test('names the file at the former place when its place is empty', () async {
    // Arrange
    final app = _appWith({'lib/src/common/strings.csv': _csv});

    // Act
    final read = StringsCsv.read(project: app, path: 'lib/src/common/strings/strings.csv');

    // Assert
    await expectLater(
      read,
      throwsA(isA<CsvAtFormerPlace>().having((failure) => failure.path, 'path', 'lib/src/common/strings.csv')),
    );
  });

  test('the message of the former place alone is the advice', () {
    // Arrange
    const failure = CsvAtFormerPlace('lib/src/common/strings.csv');

    // Act
    final lines = failure.lines;

    // Assert
    expect(lines, [_message]);
  });

  test('reports a missing CSV file with no former one as unreadable', () async {
    // Arrange
    final app = _appWith({});

    // Act
    final read = StringsCsv.read(project: app, path: 'lib/src/common/strings/strings.csv');

    // Assert
    await expectLater(read, throwsA(isA<UnreadableCsvFile>()));
  });
}
