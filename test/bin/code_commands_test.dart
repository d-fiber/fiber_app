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

import '../support/bin_runner.dart';
import '../support/code_app.dart';

const String _badge = 'lib/src/features/tasks/widgets/task_badge.dart';

const String _view = 'lib/src/features/tasks/tasks_view.dart';

/// A view that imports the badge without building it, and a constant the
/// badge alone reads.
const String _viewCode = '''
import 'package:fiber_app/fiber_app.dart';

import 'widgets/task_badge.dart';

const double badgeSize = 12;

@NavigatorView(name: 'tasks', isInitial: true)
final class TasksView extends StatelessWidget {
  const TasksView();
}
''';

/// A widget nobody builds, which reads the constant of the view.
const String _badgeCode = '''
import 'package:fiber_app/fiber_app.dart';

import '../tasks_view.dart';

final class TaskBadge extends StatelessWidget {
  const TaskBadge();

  double get size => badgeSize;
}
''';

/// A test that builds the badge.
const String _test = '''
import 'package:app/src/features/tasks/widgets/task_badge.dart';

final Object badge = TaskBadge();
''';

void main() {
  test('code_unused lists the widget no screen builds, and --fail fails', () async {
    // Arrange
    final app = codeAppWith({_view: _viewCode, _badge: _badgeCode});

    // Act
    final result = await runBin(script: 'code_unused', arguments: ['--fail'], app: app);

    // Assert
    expect(result.exitCode, 1);
    expect(
      result.stdout,
      '1 unused declarations of the code:\n'
      '  $_badge:5 TaskBadge: a widget no screen builds\n',
    );
  });

  test('code_unused without --fail ends well', () async {
    // Arrange
    final app = codeAppWith({_view: _viewCode, _badge: _badgeCode});

    // Act
    final result = await runBin(script: 'code_unused', arguments: [], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('TaskBadge'));
  });

  test('code_unused with --include-test counts the tests as users', () async {
    // Arrange
    final app = codeAppWith({_view: _viewCode, _badge: _badgeCode, 'test/task_badge_test.dart': _test});

    // Act
    final result = await runBin(script: 'code_unused', arguments: ['--include-test', '--fail'], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, 'Every declaration of the code is used.\n');
  });

  test('code_clean with --dry-run changes nothing', () async {
    // Arrange
    final app = codeAppWith({_view: _viewCode, _badge: _badgeCode});

    // Act
    final result = await runBin(script: 'code_clean', arguments: ['--dry-run'], app: app);

    // Assert
    expect(result.exitCode, 0);
    expect(result.stdout, contains('Dry run: nothing removed.'));
    expect(File(p.join(app, _badge)).existsSync(), isTrue);
    expect(File(p.join(app, _view)).readAsStringSync(), _viewCode);
  });

  test('code_clean asks first, and without a terminal changes nothing', () async {
    // Arrange
    final app = codeAppWith({_view: _viewCode, _badge: _badgeCode});

    // Act
    final result = await runBin(script: 'code_clean', arguments: [], app: app);

    // Assert
    expect(result.stdout, contains('Nothing removed.'));
    expect(File(p.join(app, _badge)).existsSync(), isTrue);
  });

  test(
    'code_clean with --yes deletes the widget, its import and its empty folder, then the constant it alone read',
    () async {
      // Arrange
      final app = codeAppWith({_view: _viewCode, _badge: _badgeCode});

      // Act
      final result = await runBin(script: 'code_clean', arguments: ['--yes'], app: app);
      final again = await runBin(script: 'code_unused', arguments: ['--fail'], app: app);

      // Assert
      expect(result.exitCode, 0);
      expect(result.stdout, contains('  $_view:3 badgeSize: a constant no code reads, once the others changed'));
      expect(result.stdout, contains('Changed 2 declarations.'));
      expect(File(p.join(app, _badge)).existsSync(), isFalse);
      expect(Directory(p.join(app, p.dirname(_badge))).existsSync(), isFalse);
      expect(
        File(p.join(app, _view)).readAsStringSync(),
        "import 'package:fiber_app/fiber_app.dart';\n\n"
        "@NavigatorView(name: 'tasks', isInitial: true)\n"
        'final class TasksView extends StatelessWidget {\n'
        '  const TasksView();\n'
        '}\n',
      );
      expect(again.exitCode, 0);
    },
  );

  test('code_clean with --include-test keeps what a test uses', () async {
    // Arrange
    final app = codeAppWith({_view: _viewCode, _badge: _badgeCode, 'test/task_badge_test.dart': _test});

    // Act
    final result = await runBin(script: 'code_clean', arguments: ['--include-test', '--yes'], app: app);

    // Assert
    expect(result.stdout, 'Nothing to clean.\n');
    expect(File(p.join(app, _badge)).existsSync(), isTrue);
  });
}
