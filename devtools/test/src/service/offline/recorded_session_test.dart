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

import 'package:fiber_provider_devtools/src/model/events/provider_event.dart';
import 'package:fiber_provider_devtools/src/model/events/rebuild_time_source.dart';
import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/recorded_session_fixture.dart';

void main() {
  group('recorded session', () {
    final session = loadSession();

    test('stats hold the 5 builders and 2 notifiers of the contract app', () {
      // Act
      final stats = session.stats;
      final tens = stats.consumers.firstWhere((c) => c.label == 'tens');

      // Assert
      expect(stats.isTracking, isTrue);
      expect(stats.consumers, hasLength(5));
      expect(stats.notifiers.map((n) => n.type), ['CartVM', 'CounterVM']);
      expect(stats.uselessNotifies, 11);
      expect(stats.builds, greaterThan(5));
      expect(stats.notifier(tens.notifierId)?.type, 'CounterVM');
      expect(stats.consumer(tens.id), same(tens));
      expect(stats.consumer(const ConsumerId(-1)), isNull);
      expect(stats.notifier(null), isNull);
    });

    test('events replay at the given start with their notifier', () {
      // Arrange
      final start = DateTime(2026, 1, 1, 12);

      // Act
      final events = [for (final e in session.events) e.toEvent(start)];

      // Assert
      expect(events, everyElement(isNotNull));
      expect(events.whereType<UselessNotifyEvent>(), hasLength(11));
      expect(
        events.first,
        isA<RebuildEvent>()
            .having((e) => e.reason, 'reason', RebuildReasonKind.firstBuild)
            .having((e) => e.timeSource, 'timeSource', RebuildTimeSource.build)
            .having((e) => e.timestamp, 'timestamp', start)
            .having((e) => e.notifierId, 'notifierId', isNotNull),
        reason: 'the recorded build time is moved to the replay time',
      );
      expect(
        events.whereType<RebuildEvent>().every((e) => e.notifierId != null),
        isTrue,
      );
    });

    test('overlay is shown with colored badges', () {
      // Act
      final overlay = session.overlay;

      // Assert
      expect(overlay.isShown, isTrue);
      expect(overlay.entries, isNotEmpty);
      expect(overlay.entries.first.color, isNotNull);
    });
  });
}
