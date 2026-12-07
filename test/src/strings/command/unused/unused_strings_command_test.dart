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

import 'package:flutter_test/flutter_test.dart';

import '../../../../strings/support/temporary_package.dart';

const String _csv =
    'group;id;en;fr\n'
    'common;next;Next;Suivant\n'
    'common;cancel;Cancel;Annuler\n';

const String _code = 'final label = S.common.next;\n';

void main() {
  test('lists a string the code never reaches, and --fail fails', () async {
    // Arrange
    final package = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': _code,
    });

    // Act
    final result = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv', '--fail'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 1);
    expect(result.stdout, '1 unused strings:\n  S.common.cancel\n');
  });

  test('without --fail, finding unused strings is not a failure', () async {
    // Arrange
    final package = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': _code,
    });

    // Act
    final result = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 0);
  });

  test('refuses --dry-run, an option of clean only', () async {
    // Arrange
    final package = packageWith({
      'assets/strings.csv': _csv,
      'lib/main.dart': _code,
    });

    // Act
    final result = await runScript(
      script: 'strings_unused',
      arguments: ['assets/strings.csv', '--dry-run'],
      package: package,
    );

    // Assert
    expect(result.exitCode, 64);
    expect(result.stderr, contains('Unknown option: --dry-run.'));
    expect(result.stderr, contains('Usage: dart run fiber_app:strings_unused'));
  });
}
