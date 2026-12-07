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

import 'package:fiber_app/fiber_app.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/widgets.dart';

import '../../../../provider/support/testing/cart_rows.dart';
import '../../../../provider/support/testing/cart_vm.dart';
import '../../../../provider/support/testing/failure_message.dart';

void main() {
  late CartVM vm;
  setUp(() => vm = CartVM());
  tearDown(() {
    ProviderDebug.disable();
    ProviderDebug.reset();
  });

  group('expectRebuilds', () {
    testWidgets('checks exactly, others and max by debugLabel', (tester) async {
      // Arrange
      await tester.pumpWidget(CartRows(vm: vm));

      // Act
      final counts = await expectRebuilds(
        tester: tester,
        action: () => vm.toggle(1),
        exactly: {'row 1': 1, 'row 0': 0},
        others: 1,
        max: 2,
      );

      // Assert
      expect(counts.keys, contains('row 1'));
      expect(
        counts.keys.where((k) => k.startsWith('ProviderBuilder<CartVM>')),
        hasLength(1),
        reason: 'the unlabelled count is keyed by its type and location',
      );
      expect(
        ProviderDebug.enabled,
        isFalse,
        reason: 'tracking is only enabled during the action',
      );
    });

    testWidgets('fails with the reason of each rebuild', (tester) async {
      // Arrange
      await tester.pumpWidget(CartRows(vm: vm, isSloppy: true));
      resetProviderStats();

      // Act
      final message = await failureMessageOf(
        expectRebuilds(
          tester: tester,
          action: () => vm.toggle(1),
          exactly: {'row 1': 1},
          others: 1,
          reason: 'toggle',
        ),
      );

      // Assert
      expect(
        message,
        allOf(
          startsWith('expectRebuilds failed (toggle):'),
          contains('others: expected 1 build(s), got 3'),
          contains('Builds during the action:'),
          contains('row 0 x1: notified (no select), after $cartToggleFrame'),
        ),
      );
      expect(
        ProviderDebug.enabled,
        isTrue,
        reason: 'tracking stays enabled when it was before the action',
      );
    });

    testWidgets('reports unknown labels and a total over max', (tester) async {
      // Arrange
      await tester.pumpWidget(CartRows(vm: vm));

      // Act
      final message = await failureMessageOf(
        expectRebuilds(
          tester: tester,
          action: () => vm.toggle(1),
          exactly: {'row 9': 1},
          max: 1,
        ),
      );

      // Assert
      expect(
        message,
        allOf(
          contains(
            'row 9: expected 1 build(s), got 0 (no builder labelled '
            '"row 9" built)',
          ),
          contains('total: expected at most 1 build(s), got 2'),
        ),
      );
    });

    testWidgets('counts a rebuild in the second frame, caused by a notify '
        'made during the build of the first one', (tester) async {
      // Arrange
      final key = GlobalKey<_NotifyOnBuildState>();
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Provider.value(
            value: vm,
            builder: (context, provider, child) => Column(
              children: [
                _NotifyOnBuild(key: key, vm: vm),
                ProviderBuilder<CartVM>(
                  debugLabel: 'row 1',
                  select: (p) => p.state.selected[1],
                  builder: (p) => Text('${p.state.selected[1]}'),
                ),
              ],
            ),
          ),
        ),
      );

      // Act
      await expectRebuilds(
        tester: tester,
        action: () => key.currentState?.toggleOnBuild(1),
        exactly: {'row 1': 1},
      );

      // Assert
      expect(find.text('true'), findsOneWidget);
    });
  });
}

/// Toggles an item of [vm] during its next build.
final class _NotifyOnBuild extends StatefulWidget {
  final CartVM vm;

  const _NotifyOnBuild({super.key, required this.vm});

  @override
  State<_NotifyOnBuild> createState() => _NotifyOnBuildState();
}

final class _NotifyOnBuildState extends State<_NotifyOnBuild> {
  int? _toggle;

  void toggleOnBuild(int i) => setState(() => _toggle = i);

  @override
  Widget build(BuildContext context) {
    if (_toggle case final i?) {
      _toggle = null;
      widget.vm.toggle(i);
    }
    return const SizedBox();
  }
}
