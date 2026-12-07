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

import 'package:fiber_provider_devtools/src/controller/provider_controller.dart';
import 'package:fiber_provider_devtools/src/controller/timeline/timeline_kind.dart';
import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:fiber_provider_devtools/src/service/offline/fake_provider_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/recorded_session_fixture.dart';

RebuildEvent rebuild({
  required int consumerId,
  required String label,
  RebuildReasonKind reason = RebuildReasonKind.selectChanged,
  String? origin,
}) => RebuildEvent(
  timestamp: DateTime(2026),
  consumerId: ConsumerId(consumerId),
  label: label,
  reason: reason,
  origin: origin,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeProviderService service;
  late ProviderController controller;

  setUp(() async {
    service = recordedService();
    controller = ProviderController(service: service, pollInterval: null);
    await settle();
  });

  tearDown(() {
    controller.dispose();
    service.dispose();
  });

  test('fetches stats, overlay and explainRebuilds on start', () {
    // Assert
    expect(service.calls, ['stats', 'overlay(null)', 'explainRebuilds(null)']);
    expect(controller.stats?.consumers, hasLength(5));
    expect(controller.overlay?.isShown, isTrue);
    expect(controller.explainRebuilds, isFalse);
    expect(controller.error, isNull);
  });

  test('records the events, newest first', () async {
    // Act
    service.emitSession(DateTime(2026));
    await settle();

    // Assert
    expect(controller.events, hasLength(loadSession().events.length));
    expect(controller.visibleEvents.first, same(controller.events.last));
  });

  test('keeps at most maxEvents', () async {
    // Arrange
    final small = ProviderController(
      service: service,
      pollInterval: null,
      maxEvents: 3,
    );
    addTearDown(small.dispose);

    // Act
    for (var i = 0; i < 5; i++) {
      service.emit(rebuild(consumerId: 1, label: 'e$i'));
    }
    await settle();

    // Assert
    expect(small.events.cast<RebuildEvent>().map((e) => e.label), [
      'e2',
      'e3',
      'e4',
    ]);
  });

  test('pause drops the events, resume and clear', () async {
    // Act
    controller.togglePause();
    service.emit(rebuild(consumerId: 1, label: 'a'));
    service.emit(rebuild(consumerId: 1, label: 'b'));
    await settle();

    // Assert
    expect(controller.events, isEmpty);
    expect(controller.droppedEvents, 2);

    // Act
    controller.togglePause();

    // Assert
    expect(controller.droppedEvents, 0);

    // Act
    service.emit(rebuild(consumerId: 1, label: 'c'));
    await settle();

    // Assert
    expect(controller.events, hasLength(1));

    // Act
    controller.clearTimeline();

    // Assert
    expect(controller.events, isEmpty);
  });

  testWidgets('a burst of events notifies once per frame', (tester) async {
    // Arrange
    final burstService = recordedService();
    final burst = ProviderController(service: burstService, pollInterval: null);
    addTearDown(burstService.dispose);
    addTearDown(burst.dispose);
    await tester.pump();
    var notifications = 0;
    burst.addListener(() => notifications++);

    // Act
    for (var i = 0; i < 100; i++) {
      burstService.emit(rebuild(consumerId: 1, label: 'e$i'));
    }
    await tester.pump();
    await tester.pump();

    // Assert
    expect(notifications, 1);
    expect(burst.events, hasLength(100));
    expect((burst.visibleEvents.first as RebuildEvent).label, 'e99');
  });

  test('an event keeps the stats tables and the graph', () async {
    // Arrange
    final builders = controller.buildersByBuilds;
    final notifiers = controller.notifiersByUselessNotifies;
    final layout = controller.graphLayout;
    final visible = controller.visibleEvents;

    // Act
    service.emit(rebuild(consumerId: 1, label: 'x'));
    await settle();

    // Assert
    expect(controller.buildersByBuilds, same(builders));
    expect(controller.notifiersByUselessNotifies, same(notifiers));
    expect(controller.graphLayout, same(layout));
    expect(controller.visibleEvents, isNot(same(visible)));
    expect(controller.visibleEvents, hasLength(1));
  });

  test('a refresh with unchanged stats notifies nothing', () async {
    // Arrange
    final builders = controller.buildersByBuilds;
    final layout = controller.graphLayout;
    var notifications = 0;
    controller.addListener(() => notifications++);

    // Act
    await controller.refreshStats();

    // Assert
    expect(notifications, 0);
    expect(controller.buildersByBuilds, same(builders));
    expect(controller.graphLayout, same(layout));

    // Act
    service.stats = const StatsSnapshot(isTracking: true);
    await controller.refreshStats();

    // Assert
    expect(notifications, 1);
    expect(controller.buildersByBuilds, isEmpty);
  });

  test('a refresh notifies a new error once', () async {
    // Arrange
    service.isRegistered = false;
    var notifications = 0;
    controller.addListener(() => notifications++);

    // Act
    await controller.refreshStats();
    await controller.refreshStats();

    // Assert
    expect(notifications, 1);
    expect(controller.error, contains('not registered'));
  });

  group('filters', () {
    setUp(() async {
      service.emitSession(DateTime(2026));
      await settle();
    });

    test('by text (label, origin, change)', () {
      // Act
      controller.query = 'TITLE';

      // Assert
      expect(
        controller.visibleEvents
            .whereType<RebuildEvent>()
            .map((e) => e.label)
            .toSet(),
        {'title'},
      );

      // Act
      controller.query = 'CounterVM.increment';

      // Assert
      expect(
        controller.visibleEvents.whereType<UselessNotifyEvent>(),
        hasLength(11),
        reason: 'the 11 useless notifies come from CounterVM.increment',
      );
      expect(
        controller.visibleEvents.whereType<RebuildEvent>().single.label,
        'tens',
        reason: 'the increment to 10 rebuilt tens',
      );

      // Act
      controller.query = 'false → true';

      // Assert
      expect(
        controller.visibleEvents.cast<RebuildEvent>().map((e) => e.label),
        ['cart'],
      );
    });

    test('by notifier (rebuilds joined through the stats)', () {
      // Arrange
      final counter = controller.stats?.notifiers.firstWhere(
        (n) => n.type == 'CounterVM',
      );

      // Act
      controller.notifierFilter = counter?.id;
      final visible = controller.visibleEvents;

      // Assert
      expect(counter, isNotNull);
      expect(visible, isNotEmpty);
      for (final e in visible) {
        expect(controller.notifierIdOf(e), counter?.id);
      }
      expect(visible.whereType<RebuildEvent>().map((e) => e.label).toSet(), {
        'tens',
      });
    });

    test('by notifier: the notifierId of the event wins', () async {
      // Arrange
      final builderUnknownToStats = RebuildEvent(
        timestamp: DateTime(2026),
        consumerId: const ConsumerId(999),
        label: 'gone',
        reason: RebuildReasonKind.selectChanged,
        notifierId: const NotifierId(42),
      );

      // Act
      service.emit(builderUnknownToStats);
      await settle();

      // Assert
      expect(
        controller.notifierIdOf(controller.visibleEvents.first),
        const NotifierId(42),
      );

      // Act
      controller.notifierFilter = const NotifierId(42);

      // Assert
      expect(
        controller.visibleEvents.cast<RebuildEvent>().map((e) => e.label),
        ['gone'],
      );
      expect(
        controller.notifierIdOf(rebuild(consumerId: 999, label: 'old')),
        isNull,
        reason:
            'without notifierId the stats are joined, and they do not know '
            'the builder 999',
      );
    });

    test('by kind and first builds', () {
      // Act
      controller.kind = TimelineKind.uselessNotifies;

      // Assert
      expect(controller.visibleEvents, everyElement(isA<UselessNotifyEvent>()));

      // Act
      controller.kind = TimelineKind.rebuilds;

      // Assert
      expect(controller.visibleEvents, everyElement(isA<RebuildEvent>()));

      // Act
      final all = controller.visibleEvents.length;
      controller.showsFirstBuilds = false;

      // Assert
      expect(controller.visibleEvents.length, all - 5);
    });
  });

  test('actions call the service', () async {
    // Arrange
    service.calls.clear();

    // Act
    await controller.setTracking(false);

    // Assert
    expect(controller.stats?.isTracking, isFalse);

    // Act
    await controller.setOverlay(true);

    // Assert
    expect(controller.overlay?.isShown, isTrue);
    expect(controller.stats?.isTracking, isTrue);

    // Act
    await controller.setExplainRebuilds(true);

    // Assert
    expect(controller.explainRebuilds, isTrue);

    // Act
    service.emit(rebuild(consumerId: 1, label: 'x'));
    await settle();
    await controller.resetStats();

    // Assert
    expect(controller.stats?.consumers, isEmpty);
    expect(controller.events, isEmpty);
    expect(
      service.calls,
      containsAllInOrder([
        'setEnabled(false)',
        'overlay(true)',
        'explainRebuilds(true)',
        'reset',
        'stats',
      ]),
    );
  });

  test('explainRebuilds not available', () async {
    // Arrange
    service.supportsExplainRebuilds = false;

    // Act
    await controller.setExplainRebuilds(true);

    // Assert
    expect(controller.explainRebuilds, isNull);
    expect(controller.error, contains('explainRebuilds is not available'));
  });

  test('errors when the extensions are not registered', () async {
    // Arrange
    service.isRegistered = false;

    // Act
    await controller.refreshStats();

    // Assert
    expect(controller.error, contains('not registered'));
    expect(controller.stats, isNotNull, reason: 'keeps the last stats');

    // Act
    service.isRegistered = true;
    await controller.refreshStats();

    // Assert
    expect(controller.error, isNull);
  });

  test('refreshes on reconnection', () async {
    // Act
    service.isConnected = false;

    // Assert
    expect(controller.isConnected, isFalse);

    // Act
    service.calls.clear();
    service.isConnected = true;
    await settle();

    // Assert
    expect(service.calls, contains('stats'));
  });

  test('polls the stats', () async {
    // Arrange
    final polled = ProviderController(
      service: service,
      pollInterval: const Duration(milliseconds: 10),
    );
    addTearDown(polled.dispose);
    await settle();
    service.calls.clear();

    // Act
    await Future<void>.delayed(const Duration(milliseconds: 35));

    // Assert
    expect(
      service.calls.where((c) => c == 'stats').length,
      greaterThanOrEqualTo(2),
    );

    // Act
    polled.isAutoRefreshing = false;
    await settle();
    service.calls.clear();
    await Future<void>.delayed(const Duration(milliseconds: 30));

    // Assert
    expect(service.calls, isEmpty);
  });
}
