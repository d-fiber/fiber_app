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

@Timeout(Duration(minutes: 5))
library;

import 'package:flutter_test/flutter_test.dart';

import 'support/flutter_app.dart';
import 'support/generated_code.dart';

const String _csv =
    'group;id;en;fr\n'
    'add;title;{i_tasks} New task;{i_tasks} Nouvelle tâche\n'
    'add;summary;{i_tasks} tasks for {s_owner};{s_owner} a {i_tasks} tâches\n'
    'add;counts;{li_counts} tasks;{li_counts} tâches\n'
    'add;names;{ls_names};{ls_names}\n'
    'add;prices;{d_price} or {ld_prices};{d_price} ou {ld_prices}\n'
    'add;repeated;{s_word}, {s_word}!;{s_word} ? {s_word} !\n'
    "add;tricky;{i_width}x{i_height}px, it's \$5 {name};{i_width}x{i_height}px, \$5 {name}\n"
    'add;english_only;{i_count} only in English;\n';

const String _appTest = r'''
import 'package:flutter_test/flutter_test.dart';
import 'package:scenario_app/gen/variables.g.dart';

void main() {
  test('each variable is shown, a list separated by a comma and a space', () {
    expect(S.add.title(3), '3 New task');
    expect(S.add.summary(tasks: 2, owner: 'Ana'), '2 tasks for Ana');
    expect(S.add.counts(const [5, 4, 3]), '5, 4, 3 tasks');
    expect(S.add.names(const ['Ana', 'Bo']), 'Ana, Bo');
    expect(S.add.prices(price: 2.5, prices: const [1.0, 3.25]), '2.5 or 1.0, 3.25');
    expect(S.add.repeated('hey'), 'hey, hey!');
    expect(S.add.tricky(width: 3, height: 4), "3x4px, it's \$5 {name}");
  });

  test('each language places the variables where it needs them', () {
    final french = S.languageOf(Language.fr).add;
    expect(french.title(3), '3 Nouvelle tâche');
    expect(french.summary(tasks: 2, owner: 'Ana'), 'Ana a 2 tâches');
    expect(french.counts(const [5, 4, 3]), '5, 4, 3 tâches');
    expect(french.repeated('hé'), 'hé ? hé !');
    expect(french.englishOnly(1), '1 only in English');
  });
}
''';

void main() {
  test('the generated methods compile and show their values', () async {
    // Arrange
    final files = {'lib/gen/variables.g.dart': generatedOf(_csv), 'test/variables_test.dart': _appTest};

    // Act
    final output = await runFlutterApp(files: files);

    // Assert
    expect(output, contains('All tests passed!'));
  });
}
