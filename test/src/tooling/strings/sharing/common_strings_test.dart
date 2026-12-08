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

import 'package:fiber_app_lints/strings.dart';
import 'package:flutter_test/flutter_test.dart';

const String _csv =
    'group;id;en;fr\n'
    'app;title;Tasks;Tâches\n'
    'tasks;title;Tasks;Tâches\n'
    'tasks;settings;Settings;Réglages\n'
    'tasks;remove;Remove;Supprimer\n'
    'settings;title;Settings;Réglages\n'
    'settings;sync_now;Sync now;Synchroniser\n';

List<String> _families(String csv) => <String>[
  for (final string in RepeatedString.allIn(StringTable.parse(csv)))
    '${string.keys.join(', ')} -> ${string.target}',
];

void main() {
  test('rows with the same texts in every language are one family', () {
    // Act
    final families = _families(_csv);

    // Assert
    expect(families, <String>[
      'app.title, tasks.title -> common.tasks',
      'tasks.settings, settings.title -> common.settings',
    ]);
  });

  test('the same English text translated two ways is not repeated', () {
    // Act
    final families = _families(
      'group;id;en;fr\n'
      'tasks;open;Open;Ouvrir\n'
      'store;open;Open;Ouvert\n',
    );

    // Assert
    expect(families, isEmpty);
  });

  test('a string already in common is the one the others join', () {
    // Act
    final families = _families(
      'group;id;en\n'
      'tasks;cancel;Cancel\n'
      'common;cancel_action;Cancel\n',
    );

    // Assert
    expect(families, <String>[
      'tasks.cancel, common.cancelAction -> common.cancelAction',
    ]);
  });

  test('a long text keeps the id of its first row', () {
    // Act
    final families = _families(
      'group;id;en\n'
      'tasks;empty;Nothing to do yet, add one.\n'
      'home;empty_list;Nothing to do yet, add one.\n',
    );

    // Assert
    expect(families, <String>['tasks.empty, home.emptyList -> common.empty']);
  });

  test('an id common already has is not taken twice', () {
    // Act
    final families = _families(
      'group;id;en\n'
      'common;save;Keep\n'
      'tasks;save;Save\n'
      'add;save;Save\n',
    );

    // Assert
    expect(families, <String>['tasks.save, add.save -> common.tasksSave']);
  });

  test('rows with no text repeat nothing', () {
    // Act
    final families = _families(
      'group;id;en\n'
      'tasks;later;\n'
      'add;later;\n',
    );

    // Assert
    expect(families, isEmpty);
  });

  test('the move writes one row in common and removes the others', () {
    // Arrange
    final table = StringTable.parse(_csv);

    // Act
    final moved = CommonStrings.of(
      csv: _csv,
      repeated: RepeatedString.allIn(table),
    );

    // Assert
    expect(
      moved.csv,
      'group;id;en;fr\n'
      'common;tasks;Tasks;Tâches\n'
      'common;settings;Settings;Réglages\n'
      'tasks;remove;Remove;Supprimer\n'
      'settings;sync_now;Sync now;Synchroniser\n',
    );
    expect(
      moved.renames.map((from, to) => MapEntry('$from', '$to')),
      <String, String>{
        'app.title': 'common.tasks',
        'tasks.title': 'common.tasks',
        'tasks.settings': 'common.settings',
        'settings.title': 'common.settings',
      },
    );
  });

  test('the new row follows the rows of common, quotes and CRLF kept', () {
    // Arrange
    const csv =
        'group;id;en\r\n'
        'common;next;Next\r\n'
        'tasks;hello;"Hello; you"\r\n'
        'home;hi;"Hello; you"';

    // Act
    final moved = CommonStrings.of(
      csv: csv,
      repeated: RepeatedString.allIn(StringTable.parse(csv)),
    );

    // Assert
    expect(
      moved.csv,
      'group;id;en\r\n'
      'common;next;Next\r\n'
      'common;hello;"Hello; you"\r\n',
    );
  });

  test('a moved row joins its row of common when it is there already', () {
    // Arrange
    const csv =
        'group;id;en\n'
        'common;cancel;Cancel\n'
        'tasks;cancel;Cancel\n';

    // Act
    final moved = CommonStrings.of(
      csv: csv,
      repeated: RepeatedString.allIn(StringTable.parse(csv)),
    );

    // Assert
    expect(moved.csv, 'group;id;en\ncommon;cancel;Cancel\n');
  });

  test('the chains of the moved strings read their new key', () {
    // Arrange
    final table = StringTable.parse(_csv);
    final moved = CommonStrings.of(
      csv: _csv,
      repeated: RepeatedString.allIn(table),
    );
    const source = '''
import '../../../strings/sharing/gen/strings.g.dart' as strings;

final a = S.tasks.settings;
final b = S.settings.title.length;
final c = strings.S.app.title;
final d = S.tasks.remove;
final e = S.languageOf(Language.fr).tasks.settings;
// S.tasks.title stays in a comment.
''';

    // Act
    final renamed = StringChains.of(source).renamed(moved.renames);

    // Assert
    expect(renamed, '''
import '../../../strings/sharing/gen/strings.g.dart' as strings;

final a = S.common.settings;
final b = S.common.settings.length;
final c = strings.S.common.tasks;
final d = S.tasks.remove;
final e = S.languageOf(Language.fr).common.settings;
// S.tasks.title stays in a comment.
''');
  });

  test('a group read whole is known, so its strings stay', () {
    // Act
    final groups = StringChains.of(
      'final texts = S.tasks; final a = S.add.save;',
    ).wholeGroups;

    // Assert
    expect(groups, <GroupName>{const GroupName('tasks')});
  });

  test('languageOf kept whole is known, so no string moves', () {
    // Act
    final chains = StringChains.of(
      'final french = S.languageOf(Language.fr); final a = S.add.save;',
    );

    // Assert
    expect(chains.readsEveryGroup, isTrue);
    expect(StringChains.of('final a = S.add.save;').readsEveryGroup, isFalse);
  });
}
