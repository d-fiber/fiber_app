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

import 'dart:ui';

import 'package:fiber_provider_devtools/src/controller/graph/graph_layout.dart';
import 'package:fiber_provider_devtools/src/controller/graph/graph_node.dart';
import 'package:fiber_provider_devtools/src/controller/graph/graph_node_key.dart';
import 'package:fiber_provider_devtools/src/model/ids/consumer_id.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/recorded_session_fixture.dart';

GraphNode nodeOf({required GraphLayout layout, required GraphNodeKey key}) =>
    layout.node(key) ?? fail('no node ${key.value} in the layout');

/// The key of the node of the notifier [id].
GraphNodeKey notifierKey(int id) => GraphNodeKey.notifier(NotifierId(id));

/// The key of the node of the builder [id].
GraphNodeKey builderKey(int id) => GraphNodeKey.builder(ConsumerId(id));

void main() {
  test('two layers, notifier centered on its builders', () {
    // Arrange
    const stats = StatsSnapshot(
      isTracking: true,
      notifiers: [
        NotifierInfo(id: NotifierId(1), type: 'A'),
        NotifierInfo(id: NotifierId(2), type: 'B'),
      ],
      consumers: [
        ConsumerInfo(
          id: ConsumerId(10),
          label: 'a1',
          notifierId: NotifierId(1),
          builds: 10,
        ),
        ConsumerInfo(
          id: ConsumerId(11),
          label: 'a2',
          notifierId: NotifierId(1),
          builds: 5,
        ),
        ConsumerInfo(
          id: ConsumerId(12),
          label: 'b1',
          notifierId: NotifierId(2),
          builds: 1,
        ),
        ConsumerInfo(id: ConsumerId(13), label: 'orphan', builds: 1),
        ConsumerInfo(
          id: ConsumerId(14),
          label: 'gone',
          notifierId: NotifierId(2),
          isMounted: false,
        ),
      ],
    );

    // Act
    final layout = computeGraphLayout(stats: stats);
    final withDisposed = computeGraphLayout(
      stats: stats,
      includeDisposed: true,
    );

    // Assert
    expect(layout.nodes.map((n) => n.key), [
      notifierKey(1),
      builderKey(10),
      builderKey(11),
      notifierKey(2),
      builderKey(12),
      builderKey(13),
    ]);
    final n1 = nodeOf(layout: layout, key: notifierKey(1));
    final a1 = nodeOf(layout: layout, key: builderKey(10));
    final a2 = nodeOf(layout: layout, key: builderKey(11));
    expect(n1.rect.center.dy, (a1.rect.center.dy + a2.rect.center.dy) / 2);
    expect(n1.rect.left, lessThan(a1.rect.left));
    expect(a1.rect.top, lessThan(a2.rect.top));
    expect(layout.edges, hasLength(3), reason: 'no edge for the orphan');
    expect(layout.edges.first.weight, 1);
    expect(layout.edges[1].weight, 0.5);
    for (final node in layout.nodes) {
      expect(
        Offset.zero & layout.size,
        predicate<Rect>((r) => r.contains(node.rect.bottomRight)),
      );
    }
    expect(withDisposed.node(builderKey(14)), isNotNull);
  });

  test('recorded session', () {
    // Arrange
    final stats = loadSession().stats;

    // Act
    final layout = computeGraphLayout(stats: stats);

    // Assert
    expect(layout.nodes.whereType<NotifierNode>(), hasLength(2));
    expect(layout.edges, hasLength(5));
  });
}
