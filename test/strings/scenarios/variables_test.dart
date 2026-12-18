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
import 'support/generated_code.dart';

const String _csvPath = 'assets/strings.csv';

const String _csv =
    'group;id;en;fr\n'
    'add;title;{i_tasks} New task;{i_tasks} Nouvelle tâche\n'
    'add;summary;{i_tasks} tasks for {s_owner};{s_owner} a {i_tasks} tâches\n'
    'add;counts;{li_counts} tasks;{li_counts} tâches\n'
    'add;cancel;Cancel;Annuler\n';

void main() {
  test('one variable gives a positional parameter, two or more give named ones', () {
    // Arrange
    const csv = _csv;

    // Act
    final generated = generatedOf(csv);

    // Assert
    expect(generated, containsCode('String title(int tasks) =>'));
    expect(generated, containsCode('String summary({required int tasks, required String owner}) =>'));
    expect(generated, containsCode('String counts(List<int> counts) => switch (_language ?? S.current) {'));
    expect(generated, containsCode('String get cancel =>'));
  });

  test('strings writes the methods of every type', () async {
    // Arrange
    final app = packageWith({
      _csvPath:
          'group;id;en\n'
          'all;values;{s_name} {i_count} {d_price} {ls_names} {li_counts} {ld_prices}\n',
    });

    // Act
    final result = await runScript(script: 'strings', arguments: [_csvPath], package: app);
    final generated = File(p.join(app, 'lib/gen/app/strings.g.dart')).readAsStringSync();

    // Assert
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(
      generated,
      containsCode(
        'String values({required String name, required int count, required double price, '
        'required List<String> names, required List<int> counts, required List<double> prices})',
      ),
    );
  });

  test('each refusal names the file, the line, the string, the language and the variable', () async {
    // Arrange
    const cases = {
      'home;status;{b_isOn};{b_isOn}': 'the en text of home.status writes the variable {b_isOn}, but "b" is not a type',
      'home;title;{s_name};{s_class}': 'the fr text of home.title writes the variable {s_class}, but "class" cannot',
      'home;size;{i_size} {d_size};': 'the en text of home.size writes the variable size as {i_size} and as {d_size}',
      'add;title;{i_tasks} New task;Nouvelle tâche': 'the fr text of add.title does not write {i_tasks}',
      'add;title;New task;{s_owner} tâche': 'the fr text of add.title writes {s_owner}, which the en text does not',
      'add;title;{i_tasks} task;{s_tasks} tâche':
          'the fr text of add.title writes {s_tasks}, but the en text writes {i_tasks}',
    };

    for (final MapEntry(key: row, value: message) in cases.entries) {
      // Act
      final app = packageWith({_csvPath: 'group;id;en;fr\n$row\n'});
      final result = await runScript(script: 'strings', arguments: [_csvPath], package: app);

      // Assert
      expect(result.exitCode, 65, reason: row);
      expect(result.stderr, contains('$_csvPath: Line 2: $message'), reason: row);
      expect(File(p.join(app, 'lib/gen/app/strings.g.dart')).existsSync(), isFalse, reason: row);
    }
  });

  test('the prefix b of a bool is refused with the list of the prefixes', () async {
    // Arrange
    final app = packageWith({_csvPath: 'group;id;en\nhome;status;Online: {b_isOnline}\n'});

    // Act
    final result = await runScript(script: 'strings', arguments: [_csvPath], package: app);

    // Assert
    expect(result.exitCode, 65);
    expect(
      result.stderr,
      contains('write one of s (String), i (int), d (double), ls (List<String>), li (List<int>), ld (List<double>)'),
    );
  });

  test('unused and clean count a string read through a call', () async {
    // Arrange
    final app = packageWith({
      _csvPath: _csv,
      'lib/main.dart':
          'final a = S.add.title(3);\n'
          "final b = S.languageOf(Language.fr).add.summary(tasks: 2, owner: 'Ana').length;\n",
    });

    // Act
    final unused = await runScript(script: 'strings_unused', arguments: [_csvPath], package: app);
    final clean = await runScript(script: 'strings_clean', arguments: [_csvPath, '--yes'], package: app);
    final csv = File(p.join(app, _csvPath)).readAsStringSync();

    // Assert
    expect(unused.stdout, contains('S.add.counts'));
    expect(unused.stdout, contains('S.add.cancel'));
    expect(unused.stdout, isNot(contains('S.add.title')));
    expect(unused.stdout, isNot(contains('S.add.summary')));
    expect(clean.stdout, contains('Removed 2 rows'));
    expect(
      csv,
      'group;id;en;fr\n'
      'add;title;{i_tasks} New task;{i_tasks} Nouvelle tâche\n'
      'add;summary;{i_tasks} tasks for {s_owner};{s_owner} a {i_tasks} tâches\n',
    );
  });

  test('common moves a repeated text with variables and renames its calls', () async {
    // Arrange
    final app = packageWith({
      _csvPath:
          'group;id;en;fr\n'
          'tasks;left;{i_count} left;{i_count} restantes\n'
          'inbox;remaining;{i_count} left;{i_count} restantes\n',
      'lib/main.dart': 'final a = S.tasks.left(1);\nfinal b = S.inbox.remaining(2).length;\n',
    });

    // Act
    final result = await runScript(script: 'strings_common', arguments: [_csvPath, '--yes'], package: app);
    String read(String path) => File(p.join(app, path)).readAsStringSync();

    // Assert
    expect(result.exitCode, 0, reason: '${result.stderr}');
    expect(read(_csvPath), 'group;id;en;fr\ncommon;left;{i_count} left;{i_count} restantes\n');
    expect(read('lib/main.dart'), 'final a = S.common.left(1);\nfinal b = S.common.left(2).length;\n');
    expect(read('lib/gen/app/strings.g.dart'), containsCode('String left(int count) =>'));
  });
}
