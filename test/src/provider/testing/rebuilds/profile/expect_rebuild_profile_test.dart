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

import 'dart:convert';
import 'dart:io';

import 'package:fiber_app/testing.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../../../../provider/support/testing/cart_app.dart';
import '../../../../../provider/support/testing/cart_rows.dart';
import '../../../../../provider/support/testing/cart_vm.dart';
import '../../../../../provider/support/testing/failure_message.dart';
import '../../../../../provider/support/testing/golden_updates.dart';

/// The directory of this test file, where a relative profile directory is
/// resolved.
const _testDirectory = 'test/src/provider/testing/rebuilds/profile';

void main() {
  group('expectRebuildProfile', () {
    late Directory dir;
    late CartVM vm;

    setUp(() {
      vm = CartVM();
      dir = Directory.systemTemp.createTempSync('rebuild_profile');
    });
    tearDown(() => dir.deleteSync(recursive: true));

    List<RebuildStep> steps([bool isSloppy = false]) => [
      RebuildStep(
        name: 'mount',
        action: (t) => t.pumpWidget(CartRows(vm: vm, isSloppy: isSloppy)),
      ),
      RebuildStep(name: 'toggle', action: (t) => vm.toggle(0)),
      RebuildStep(name: 'rename', action: (t) => vm.rename('x')),
    ];

    Future<void> writeProfile(WidgetTester tester) async {
      await withGoldenUpdates(
        isUpdating: true,
        body: () => expectRebuildProfile(
          tester: tester,
          name: 'cart',
          steps: steps(),
          directory: dir.path,
        ),
      );
      await tester.pumpWidget(const SizedBox());
      vm = CartVM();
    }

    Future<String> failureAgainstProfile({
      required WidgetTester tester,
      required String name,
      required List<RebuildStep> steps,
    }) async {
      late String message;
      await withGoldenUpdates(
        isUpdating: false,
        body: () async {
          message = await failureMessageOf(
            expectRebuildProfile(
              tester: tester,
              name: name,
              steps: steps,
              directory: dir.path,
            ),
          );
        },
      );
      return message;
    }

    testWidgets('writes the profile with --update-goldens', (tester) async {
      // Arrange
      final file = File('${dir.path}/cart.rebuilds.json');

      // Act
      await writeProfile(tester);

      // Assert
      final json = jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
      expect(json['name'], 'cart');
      final saved = json['steps'] as List<Object?>?;
      expect(saved?[1], {
        'step': 'toggle',
        'builders': 2,
        'builds': 2,
        'rebuilds': {'ProviderBuilder<CartVM> @ cart_rows.dart': 1, 'row 0': 1},
      }, reason: 'an unlabelled builder is saved without line and column');
      expect(saved?[2], {
        'step': 'rename',
        'builders': 1,
        'builds': 1,
        'rebuilds': {'title': 1},
      });
    });

    testWidgets('matches an identical run', (tester) async {
      // Arrange
      await writeProfile(tester);

      // Act
      Future<void> check() => withGoldenUpdates(
        isUpdating: false,
        body: () => expectRebuildProfile(
          tester: tester,
          name: 'cart',
          steps: steps(),
          directory: dir.path,
        ),
      );

      // Assert
      await check();
    });

    testWidgets('a regression fails with a readable diff', (tester) async {
      // Arrange
      await writeProfile(tester);

      // Act
      final message = await failureAgainstProfile(
        tester: tester,
        name: 'cart',
        steps: steps(true),
      );

      // Assert
      expect(message, startsWith('Rebuild profile "cart" changed ('));
      expect(
        message,
        contains(
          '  toggle now rebuilds 4 builders (was 2), 4 builds (was 2)\n',
        ),
      );
      expect(
        message,
        contains(
          '    row 1: 1 build (was 0), e.g. notified (no select), '
          'after ${cartToggleFrame}cart_vm.dart:',
        ),
      );
      expect(message, contains('  rename now rebuilds 4 builders (was 1)'));
      expect(
        message,
        endsWith(
          'Run `flutter test --update-goldens` to accept the new profile.',
        ),
      );
    });

    testWidgets('lists added and removed steps', (tester) async {
      // Arrange
      await writeProfile(tester);

      // Act
      final message = await failureAgainstProfile(
        tester: tester,
        name: 'cart',
        steps: [
          steps()[0],
          RebuildStep(name: 'toggle 1', action: (t) => vm.toggle(1)),
        ],
      );

      // Assert
      expect(message, contains('  new step "toggle 1": 2 builders, 2 builds'));
      expect(
        message,
        contains('  step "toggle" removed (was 2 builders, 2 builds)'),
      );
      expect(
        message,
        contains('  step "rename" removed (was 1 builder, 1 build)'),
      );
    });

    testWidgets('a relative directory is relative to the test file', (
      tester,
    ) async {
      // Arrange
      final relative = Directory('$_testDirectory/tmp_rebuild_profiles');
      addTearDown(() {
        if (relative.existsSync()) {
          relative.deleteSync(recursive: true);
        }
      });

      // Act
      await withGoldenUpdates(
        isUpdating: true,
        body: () => expectRebuildProfile(
          tester: tester,
          name: 'cart',
          steps: steps(),
          directory: 'tmp_rebuild_profiles',
        ),
      );

      // Assert
      expect(File('${relative.path}/cart.rebuilds.json').existsSync(), isTrue);
    });

    testWidgets('a missing profile fails with the current one', (tester) async {
      // Act
      final message = await failureAgainstProfile(
        tester: tester,
        name: 'missing',
        steps: steps(),
      );

      // Assert
      expect(message, startsWith('No rebuild profile "missing" at '));
      expect(message, contains('flutter test --update-goldens'));
      expect(message, contains('  toggle: 2 builders, 2 builds'));
    });
  }, skip: kIsWeb ? 'rebuild profiles are files: not on the web' : null);

  group('expectRebuildProfile budgets', () {
    late Directory dir;
    setUp(resetProviderStats);
    setUp(() => dir = Directory.systemTemp.createTempSync('budget_profile'));
    tearDown(() => dir.deleteSync(recursive: true));

    Future<void> profile({
      required WidgetTester tester,
      required bool isSloppy,
      required bool isUpdating,
    }) {
      final vm = CartVM();
      return withGoldenUpdates(
        isUpdating: isUpdating,
        body: () => expectRebuildProfile(
          tester: tester,
          name: 'cart',
          directory: dir.path,
          steps: [
            RebuildStep(
              name: 'mount',
              action: (t) => t.pumpWidget(CartApp(vm: vm, isSloppy: isSloppy)),
            ),
            RebuildStep(
              name: 'toggle',
              action: (t) => vm.toggle(0),
              budget: const Budget(maxBuilds: 1, maxSelectEvaluations: 3),
            ),
          ],
        ),
      );
    }

    testWidgets('within budget: passes', (tester) async {
      // Arrange
      await profile(tester: tester, isSloppy: false, isUpdating: true);
      await tester.pumpWidget(const SizedBox());

      // Act
      Future<void> check() =>
          profile(tester: tester, isSloppy: false, isUpdating: false);

      // Assert
      await check();
    });

    testWidgets('over budget fails, even with --update-goldens', (
      tester,
    ) async {
      // Act
      final message = await failureMessageOf(
        profile(tester: tester, isSloppy: true, isUpdating: true),
      );

      // Assert
      expect(message, startsWith('Rebuild profile "cart": budget exceeded:'));
      expect(message, contains('toggle is over budget (Budget(maxBuilds: 1'));
      expect(message, contains('builds: 3 > 1'));
      expect(
        File('${dir.path}/cart.rebuilds.json').existsSync(),
        isTrue,
        reason: 'the profile is written before the budget fails',
      );
    });

    testWidgets('a changed profile also lists the budget', (tester) async {
      // Arrange
      await profile(tester: tester, isSloppy: false, isUpdating: true);
      await tester.pumpWidget(const SizedBox());

      // Act
      final message = await failureMessageOf(
        profile(tester: tester, isSloppy: true, isUpdating: false),
      );

      // Assert
      expect(message, startsWith('Rebuild profile "cart" changed'));
      expect(message, contains('Budget exceeded:'));
    });
  });

  testWidgets('expectRebuildProfile fails with a clear message on the web', (
    tester,
  ) async {
    // Act
    final message = await failureMessageOf(
      expectRebuildProfile(tester: tester, name: 'cart', steps: const []),
    );

    // Assert
    expect(message, contains('not supported on the web'));
  }, skip: !kIsWeb);
}
