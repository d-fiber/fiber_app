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
import 'package:fiber_provider_devtools/src/model/reasons/rebuild_reason_kind.dart';
import 'package:fiber_provider_devtools/src/protocol/provider_event_kind.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RebuildEvent.fromJson', () {
    test('reads a full payload of an older runtime, dated by the VM', () {
      // Arrange
      final json = <String, Object?>{
        'consumerId': 3,
        'label': 'cart',
        'reason': 'selectChanged',
        'changes': ['select[1] false → true', 'select[2] 1 → 2'],
        'totalChanges': 5,
        'origin': 'CartVM.toggle (cart_vm.dart:42:5)',
        'notifies': 2,
        'detail': null,
        'message': 'select[1] false → true, ...',
      };

      // Act
      final e = RebuildEvent.fromJson(json: json, timestamp: DateTime(2026));

      // Assert
      expect(e.consumerId, 3);
      expect(e.reason, RebuildReasonKind.selectChanged);
      expect(e.changes, hasLength(2));
      expect(e.hiddenChanges, 3);
      expect(e.origin, 'CartVM.toggle (cart_vm.dart:42:5)');
      expect(e.notifies, 2);
      expect(e.detail, isNull);
      expect(e.notifierId, isNull, reason: 'older runtimes send no notifierId');
      expect(e.timeSource, RebuildTimeSource.vmEvent);
      expect(e.timestamp, DateTime(2026));
    });

    test('notifierId and build timestamp (newer runtimes)', () {
      // Arrange
      final built = DateTime(2026, 3, 4, 5, 6, 7, 8, 9);

      // Act
      final e = RebuildEvent.fromJson(
        json: {
          'consumerId': 3,
          'label': 'cart',
          'reason': 'selectChanged',
          'notifierId': 7,
          'timestamp': built.microsecondsSinceEpoch,
        },
        timestamp: DateTime(2026),
      );
      final mistyped = RebuildEvent.fromJson(
        json: {'notifierId': 'x', 'timestamp': 'y'},
        timestamp: DateTime(2026),
      );

      // Assert
      expect(e.notifierId, 7);
      expect(e.timeSource, RebuildTimeSource.build);
      expect(
        e.timestamp,
        built,
        reason: 'the build time, to the microsecond, wins over the VM time',
      );
      expect(mistyped.notifierId, isNull);
      expect(mistyped.timestamp, DateTime(2026));
    });

    test('is lenient: missing / mistyped fields, unknown reason', () {
      // Act
      final e = RebuildEvent.fromJson(
        json: {'reason': 'teleported', 'changes': 'x'},
      );

      // Assert
      expect(e.label, '?');
      expect(e.reason, RebuildReasonKind.unknown);
      expect(e.reasonName, 'teleported');
      expect(e.changes, isEmpty);
      expect(e.totalChanges, 0);
      expect(e.hiddenChanges, 0);
    });
  });

  test('fromExtensionEvent ignores other kinds and null data', () {
    // Act
    final otherKind = ProviderEvent.fromExtensionEvent(
      kind: 'Flutter.Frame',
      data: const {},
    );
    final withoutData = ProviderEvent.fromExtensionEvent(
      kind: ProviderEventKind.rebuild.wireName,
      data: null,
    );
    final useless = ProviderEvent.fromExtensionEvent(
      kind: ProviderEventKind.uselessNotify.wireName,
      data: const {
        'notifierId': 4,
        'notifierType': 'VM',
        'origin': 'VM.touch (vm.dart:1:1)',
        'count': 2,
      },
      timestamp: DateTime.fromMillisecondsSinceEpoch(1000),
    );

    // Assert
    expect(otherKind, isNull);
    expect(withoutData, isNull);
    expect(
      useless,
      isA<UselessNotifyEvent>()
          .having((e) => e.notifierLabel, 'notifierLabel', 'VM#4')
          .having((e) => e.count, 'count', 2)
          .having(
            (e) => e.timestamp,
            'timestamp',
            DateTime.fromMillisecondsSinceEpoch(1000),
          ),
    );
  });
}
