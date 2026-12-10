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

@Timeout(Duration(minutes: 3))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../support/temporary_package.dart';

const String _csvPath = 'lib/src/common/strings/strings.csv';

const String _csv =
    'group;id;en;fr\n'
    'tasks;settings;Settings;Réglages\n'
    'tasks;remove;Remove;Supprimer\n'
    'settings;title;Settings;Réglages\n';

void main() {
  test('common --dry-run lists the moves and changes nothing', () async {
    // Arrange
    final app = packageWith(<String, String>{_csvPath: _csv, 'lib/main.dart': 'final a = S.tasks.settings;\n'});

    // Act
    final result = await runScript(script: 'strings_common', arguments: <String>[_csvPath, '--dry-run'], package: app);

    // Assert
    expect(result.stdout, contains('S.tasks.settings, S.settings.title -> S.common.settings'));
    expect(File(p.join(app, _csvPath)).readAsStringSync(), _csv);
  });

  test('common --yes moves the rows, renames the code, generates', () async {
    // Arrange
    final app = packageWith(<String, String>{
      _csvPath: _csv,
      'lib/src/features/tasks/tasks_view.dart': 'final a = S.tasks.settings;\nfinal b = S.tasks.remove;\n',
      'lib/src/features/settings/settings_view.dart': 'final title = S.settings.title;\n',
      'test/settings_test.dart': 'final t = S.settings.title;\n',
    });

    // Act
    final result = await runScript(script: 'strings_common', arguments: <String>[_csvPath, '--yes'], package: app);
    String read(String path) => File(p.join(app, path)).readAsStringSync();

    // Assert
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(
      read(_csvPath),
      'group;id;en;fr\n'
      'common;settings;Settings;Réglages\n'
      'tasks;remove;Remove;Supprimer\n',
    );
    expect(read('lib/src/features/tasks/tasks_view.dart'), 'final a = S.common.settings;\nfinal b = S.tasks.remove;\n');
    expect(read('lib/src/features/settings/settings_view.dart'), 'final title = S.common.settings;\n');
    expect(read('test/settings_test.dart'), 'final t = S.common.settings;\n');
    expect(read('lib/gen/app/strings.g.dart'), contains('final class _Common {'));
  });

  test('a group the code reads whole keeps its strings', () async {
    // Arrange
    final app = packageWith(<String, String>{_csvPath: _csv, 'lib/main.dart': 'final texts = S.tasks;\n'});

    // Act
    final result = await runScript(script: 'strings_common', arguments: <String>[_csvPath, '--yes'], package: app);

    // Assert
    expect(result.stdout, contains('reads S.tasks whole'));
    expect(result.stdout, contains('nothing to move'));
    expect(File(p.join(app, _csvPath)).readAsStringSync(), _csv);
  });

  test('a read-only Dart file exits with 73 and the CSV file keeps its rows', () async {
    // Arrange
    const view = 'lib/src/features/settings/settings_view.dart';
    final app = packageWith(<String, String>{_csvPath: _csv, view: 'final title = S.settings.title;\n'});
    Process.runSync('chmod', <String>['444', p.join(app, view)]);

    // Act
    final result = await runScript(script: 'strings_common', arguments: <String>[_csvPath, '--yes'], package: app);

    // Assert
    expect(result.exitCode, 73);
    expect(result.stderr, 'Cannot write $view (Permission denied): make it writable, then run again.\n');
    expect(File(p.join(app, _csvPath)).readAsStringSync(), _csv);
  }, skip: Platform.isWindows ? 'chmod is not available' : false);
}
