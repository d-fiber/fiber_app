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

@Timeout(Duration(minutes: 2))
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../../../../strings/support/temporary_package.dart';

const String _csv =
    'group;id;en;fr\n'
    'common;next;Next;Suivant\n'
    'common;cancel;Cancel;Annuler\n';

void main() {
  test('with --yes removes the row and writes the getters', () async {
    // Arrange
    final package = packageWith({'assets/strings.csv': _csv, 'lib/main.dart': 'final label = S.common.next;\n'});

    // Act
    final result = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--yes'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 0);
    expect(
      result.stdout,
      '1 rows to remove from assets/strings.csv:\n'
      '  S.common.cancel\n'
      'Removed 1 rows, wrote lib/gen/app/strings.g.dart\n',
    );
    expect(
      File(p.join(package, 'assets/strings.csv')).readAsStringSync(),
      'group;id;en;fr\ncommon;next;Next;Suivant\n',
    );
    expect(File(p.join(package, 'lib/gen/app/strings.g.dart')).readAsStringSync(), isNot(contains('cancel')));
  });

  test('a read-only CSV file exits with 73 and keeps its rows', () async {
    // Arrange
    final package = packageWith({'assets/strings.csv': _csv, 'lib/main.dart': 'final label = S.common.next;\n'});
    Process.runSync('chmod', ['444', p.join(package, 'assets/strings.csv')]);

    // Act
    final result = await runScript(
      script: 'strings_clean',
      arguments: ['assets/strings.csv', '--yes'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 73);
    expect(result.stderr, 'Cannot write assets/strings.csv (Permission denied): make it writable, then run again.\n');
    expect(result.stdout, isNot(contains('Removed')));
    expect(File(p.join(package, 'assets/strings.csv')).readAsStringSync(), _csv);
  }, skip: Platform.isWindows ? 'chmod is not available' : false);

  test('a read-only generated file exits with 73, and a run once it is writable cleans', () async {
    // Arrange
    final package = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': 'final label = S.common.next;\n',
      'lib/gen/app/strings.g.dart': '',
    });
    final generated = p.join(package, 'lib/gen/app/strings.g.dart');
    Process.runSync('chmod', ['444', generated]);
    final arguments = ['assets/strings.csv', '--yes'];

    // Act
    final refused = await runScript(script: 'strings_clean', arguments: arguments, package: package);
    final csvAfterRefusal = File(p.join(package, 'assets/strings.csv')).readAsStringSync();
    Process.runSync('chmod', ['644', generated]);
    final again = await runScript(script: 'strings_clean', arguments: arguments, package: package);

    // Assert
    expect(refused.exitCode, 73);
    expect(refused.stderr, contains('Cannot write lib/gen/app/strings.g.dart (Permission denied)'));
    expect(csvAfterRefusal, _csv);
    expect(again.exitCode, 0, reason: '${again.stderr}');
    expect(
      File(p.join(package, 'assets/strings.csv')).readAsStringSync(),
      'group;id;en;fr\ncommon;next;Next;Suivant\n',
    );
  }, skip: Platform.isWindows ? 'chmod is not available' : false);
}
