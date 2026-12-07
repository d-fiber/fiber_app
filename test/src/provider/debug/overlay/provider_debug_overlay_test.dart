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
import 'package:fiber_app/src/provider/debug/overlay/debug_overlay_target.dart';
import 'package:fiber_app/src/provider/debug/overlay/paint/rebuild_overlay_layer.dart';
import 'package:fiber_app/src/provider/debug/overlay/paint/render_rebuild_overlay.dart';
import 'package:fiber_app/testing.dart';
import 'package:flutter/widgets.dart';

final class _VM extends ChangeNotifier {
  int a = 0;

  void incA() {
    a++;
    notifyListeners();
  }
}

RenderRebuildOverlay _shownOverlay(WidgetTester tester) => tester
    .renderObject<RenderRebuildOverlay>(find.byType(RebuildOverlayLayer).first);

Map<String, DebugOverlayTarget> _paintedBadgesByLabel(WidgetTester tester) => {
  for (final badge in _shownOverlay(tester).debugBadges)
    badge.target.label: badge.target,
};

Future<void> _show(WidgetTester tester) async {
  ProviderDebug.showRebuildOverlay = true;
  await tester.pump();
  await tester.pump();
}

Future<List<String>> _captureDebugPrints(Future<void> Function() body) async {
  final logs = <String>[];
  final previous = debugPrint;
  debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
  try {
    await body();
  } finally {
    debugPrint = previous;
  }
  return logs;
}

void _resetStatsWithoutTrackingAsTheOverlayEnablesIt() {
  resetProviderStats(false);
}

void main() {
  setUp(_resetStatsWithoutTrackingAsTheOverlayEnablesIt);

  tearDown(() {
    ProviderDebug.showRebuildOverlay = false;
    ProviderDebug.disable();
  });

  testWidgets('ProviderDebugOverlay hosts the overlay without a Navigator and '
      'never rebuilds its child', (tester) async {
    // Arrange
    final vm = _VM();
    var rootBuilds = 0;
    await tester.pumpWidget(
      ProviderDebugOverlay(
        child: Builder(
          builder: (context) {
            rootBuilds++;
            return Directionality(
              textDirection: TextDirection.ltr,
              child: Provider<_VM>.value(
                value: vm,
                builder: (context, provider, child) => Align(
                  alignment: Alignment.topLeft,
                  child: ProviderBuilder<_VM>(
                    debugLabel: 'a',
                    select: (p) => p.a,
                    builder: (p) => const SizedBox(width: 100, height: 40),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );

    // Assert
    final overlay = _shownOverlay(tester);
    expect(overlay.isAuto, isFalse);
    expect(overlay.debugBadges, isEmpty);

    // Act
    final logs = await _captureDebugPrints(() => _show(tester));
    vm.incA();
    await tester.pump();

    // Assert
    expect(_paintedBadgesByLabel(tester)['a']?.count, 1);
    expect(
      find.byType(RebuildOverlayLayer),
      findsOneWidget,
      reason: 'no automatic overlay is inserted next to the hosted one',
    );

    // Act
    ProviderDebug.showRebuildOverlay = false;
    await tester.pump();

    // Assert
    expect(_shownOverlay(tester).debugBadges, isEmpty);
    expect(rootBuilds, 1);
    expect(logs, isEmpty);
  });
}
