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

import 'package:fiber_provider_devtools/src/controller/graph/graph_node_key.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/service/offline/fake_provider_service.dart';
import 'package:fiber_provider_devtools/src/views/app/provider_dev_tools_body.dart';
import 'package:fiber_provider_devtools/src/views/timeline/rebuild_tile.dart';
import 'package:fiber_provider_devtools/src/views/timeline/useless_notify_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/recorded_session_fixture.dart';
import '../../../support/widget_harness.dart';

void main() {
  late FakeProviderService service;

  setUp(() => service = recordedService());
  tearDown(() => service.dispose());

  Finder switchOf(String key) =>
      find.descendant(of: find.byKey(Key(key)), matching: find.byType(Switch));

  Future<void> pumpScreen(WidgetTester tester) async {
    useDesktopSize(tester);
    await tester.pumpWidget(
      wrap(ProviderDevToolsBody(service: service, pollInterval: null)),
    );
    await tester.pumpAndSettle();
  }

  Future<void> emitSession(WidgetTester tester) async {
    service.emitSession(DateTime(2026, 1, 1, 12));
    await tester.pumpAndSettle();
  }

  testWidgets('controls reflect the app state', (tester) async {
    // Act
    await pumpScreen(tester);

    // Assert
    expect(find.text('Connected'), findsOneWidget);
    expect(tester.widget<Switch>(switchOf('tracking-switch')).value, isTrue);
    expect(find.textContaining('5 builders'), findsOneWidget);
    expect(find.textContaining('11 useless notifies'), findsOneWidget);
  });

  testWidgets(
    'timeline: rebuilds with reason, diff, origin; useless notifies',
    (tester) async {
      // Arrange
      await pumpScreen(tester);
      expect(find.textContaining('No event yet'), findsOneWidget);

      // Act
      await emitSession(tester);

      // Assert
      expect(find.byType(RebuildTile), findsWidgets);
      expect(find.byType(UselessNotifyTile), findsWidgets);
      final total = loadSession().events.length;
      expect(find.text('$total / $total events'), findsOneWidget);
      final newestCartTile = tester
          .widgetList<RebuildTile>(find.byType(RebuildTile))
          .firstWhere((t) => t.event.label == 'cart');
      expect(
        newestCartTile.event.reason,
        RebuildReasonKind.selectChanged,
        reason: 'newest first: the first cart tile is the last toggle',
      );
      expect(newestCartTile.notifier?.type, 'CartVM');
      expect(find.text('select[1] true → false'), findsOneWidget);
      expect(find.textContaining('after CartVM.toggle'), findsWidgets);
      expect(find.text('selectChanged'), findsWidgets);
      expect(find.text('useless notify'), findsWidgets);
    },
  );

  testWidgets('timeline: text filter, kind filter, notifier filter', (
    tester,
  ) async {
    // Arrange
    await pumpScreen(tester);
    await emitSession(tester);

    // Act
    await tester.enterText(find.byKey(const Key('timeline-filter')), 'title');
    await tester.pumpAndSettle();

    // Assert
    for (final tile in tester.widgetList<RebuildTile>(
      find.byType(RebuildTile),
    )) {
      expect(tile.event.label, 'title');
    }
    expect(find.byType(UselessNotifyTile), findsNothing);

    // Act
    await tester.enterText(find.byKey(const Key('timeline-filter')), '');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Useless notifies'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.byType(RebuildTile), findsNothing);
    expect(find.byType(UselessNotifyTile), findsWidgets);

    // Act
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('notifier-filter')));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('CartVM#').last);
    await tester.pumpAndSettle();

    // Assert
    expect(find.byType(UselessNotifyTile), findsNothing);
    for (final tile in tester.widgetList<RebuildTile>(
      find.byType(RebuildTile),
    )) {
      expect(tile.notifier?.type, 'CartVM');
    }
  });

  testWidgets('timeline: pause and clear', (tester) async {
    // Arrange
    await pumpScreen(tester);

    // Act
    await tester.tap(find.byKey(const Key('pause-button')));
    await tester.pump();
    await emitSession(tester);

    // Assert
    expect(find.byType(RebuildTile), findsNothing);
    expect(find.textContaining('paused'), findsOneWidget);

    // Act
    await tester.tap(find.byKey(const Key('pause-button')));
    await emitSession(tester);

    // Assert
    expect(find.byType(RebuildTile), findsWidgets);

    // Act
    await tester.tap(find.byKey(const Key('clear-button')));
    await tester.pumpAndSettle();

    // Assert
    expect(find.byType(RebuildTile), findsNothing);
  });

  testWidgets('builders & notifiers tables', (tester) async {
    // Arrange
    await pumpScreen(tester);

    // Act
    await tester.tap(find.text('Builders & notifiers'));
    await tester.pumpAndSettle();

    // Assert
    final builders = tester.widget<DataTable>(
      find.byKey(const Key('builders-table')),
    );
    expect(builders.rows, hasLength(5));
    expect(find.text('everything (no select)'), findsOneWidget);
    expect(find.text('92%'), findsWidgets, reason: 'tens: 11 of 12 skipped');
    expect(find.textContaining('printing the same value'), findsWidgets);
    final notifiers = tester.widget<DataTable>(
      find.byKey(const Key('notifiers-table')),
    );
    expect(notifiers.rows, hasLength(2));
    expect(find.textContaining('×11  CounterVM.increment'), findsOneWidget);
  });

  testWidgets('graph: notifiers and builders', (tester) async {
    // Arrange
    await pumpScreen(tester);
    final stats = loadSession().stats;

    // Act
    await tester.tap(find.text('Graph'));
    await tester.pumpAndSettle();

    // Assert
    for (final n in stats.notifiers) {
      expect(
        find.byKey(Key('graph-node-${GraphNodeKey.notifier(n.id).value}')),
        findsOneWidget,
      );
    }
    for (final c in stats.consumers) {
      expect(
        find.byKey(Key('graph-node-${GraphNodeKey.builder(c.id).value}')),
        findsOneWidget,
      );
    }
  });

  testWidgets('controls call the service extensions', (tester) async {
    // Arrange
    await pumpScreen(tester);
    service.calls.clear();

    // Act
    await tester.tap(switchOf('overlay-switch'));
    await tester.pumpAndSettle();

    // Assert
    expect(service.calls, contains('overlay(false)'));

    // Act
    await tester.tap(switchOf('explain-switch'));
    await tester.pumpAndSettle();

    // Assert
    expect(service.calls, contains('explainRebuilds(true)'));

    // Act
    await tester.tap(switchOf('tracking-switch'));
    await tester.pumpAndSettle();

    // Assert
    expect(service.calls, contains('setEnabled(false)'));

    // Act
    await tester.tap(find.byKey(const Key('reset-button')));
    await tester.pumpAndSettle();

    // Assert
    expect(service.calls, contains('reset'));
    expect(find.textContaining('0 builders'), findsOneWidget);
  });

  testWidgets('not connected / not registered', (tester) async {
    // Arrange
    service
      ..isConnected = false
      ..isRegistered = false;

    // Act
    await pumpScreen(tester);

    // Assert
    expect(find.text('No app connected'), findsOneWidget);
    expect(
      tester.widget<Switch>(switchOf('tracking-switch')).onChanged,
      isNull,
    );

    // Act
    service.isConnected = true;
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Connected (provider not answering)'), findsOneWidget);
    expect(find.byKey(const Key('error-banner')), findsOneWidget);

    // Act
    service.isRegistered = true;
    await tester.tap(find.byKey(const Key('refresh-button')));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Connected'), findsOneWidget);
    expect(find.byKey(const Key('error-banner')), findsNothing);
  });
}
