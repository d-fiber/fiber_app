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

import 'dart:math' as math;
import 'dart:ui' show Rect, Size;

import 'package:fiber_provider_devtools/src/controller/graph/graph_edge.dart';
import 'package:fiber_provider_devtools/src/controller/graph/graph_metrics.dart';
import 'package:fiber_provider_devtools/src/controller/graph/graph_node.dart';
import 'package:fiber_provider_devtools/src/controller/graph/graph_node_key.dart';
import 'package:fiber_provider_devtools/src/model/ids/notifier_id.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/stats_snapshot.dart';

/// The placed nodes and edges of the notifier and builder graph.
final class GraphLayout {
  /// The nodes, each notifier followed by its builders, then the builders
  /// whose notifier is unknown.
  final List<GraphNode> nodes;

  /// The lines from each notifier to its builders.
  final List<GraphEdge> edges;

  /// The size that holds every node, padding included.
  final Size size;

  /// A graph of [nodes] and [edges] that fits in [size].
  const GraphLayout({
    required this.nodes,
    required this.edges,
    required this.size,
  });

  /// The node whose [GraphNode.key] is [key], or `null` when there is none.
  GraphNode? node(GraphNodeKey key) {
    for (final node in nodes) {
      if (node.key == key) return node;
    }
    return null;
  }
}

/// The graph of [stats] in two columns: the notifiers on the left, the
/// builders listening to them on the right, sized by [metrics].
///
/// Notifiers come in id order, each vertically centered on its builders.
/// Builders whose notifier is unknown come last, without edge. Disposed
/// builders are left out unless [includeDisposed].
///
/// ```dart
/// final layout = computeGraphLayout(stats);
/// layout.node(GraphNodeKey.notifier(const NotifierId(1)))?.rect;
/// ```
GraphLayout computeGraphLayout({
  required StatsSnapshot stats,
  GraphMetrics metrics = const GraphMetrics(),
  bool includeDisposed = false,
}) {
  final consumers = [
    for (final consumer in stats.consumers)
      if (includeDisposed || consumer.isMounted) consumer,
  ];
  final notifiers = [...stats.notifiers]
    ..sort((a, b) => a.id.value.compareTo(b.id.value));
  return _TwoColumnLayout(
    metrics: metrics,
    maxBuilds: consumers.fold(1, (max, c) => math.max(max, c.builds)),
  ).place(notifiers: notifiers, consumers: consumers);
}

/// Places the nodes from top to bottom, keeping the next free height.
final class _TwoColumnLayout {
  /// The sizes of the boxes and the gaps.
  final GraphMetrics metrics;

  /// The builds of the most built builder, at least 1.
  final int maxBuilds;
  final _nodes = <GraphNode>[];
  final _edges = <GraphEdge>[];

  /// The top of the next box of the builder column.
  double _y;

  /// A layout sized by [metrics], whose edges are weighted against
  /// [maxBuilds].
  _TwoColumnLayout({required this.metrics, required this.maxBuilds})
    : _y = metrics.padding;

  /// Places each of [notifiers] with its builders among [consumers], then
  /// the builders whose notifier is not in [notifiers].
  GraphLayout place({
    required List<NotifierInfo> notifiers,
    required List<ConsumerInfo> consumers,
  }) {
    final listenersByNotifier = <NotifierId?, List<ConsumerInfo>>{};
    for (final consumer in consumers) {
      (listenersByNotifier[consumer.notifierId] ??= []).add(consumer);
    }
    for (final notifier in notifiers) {
      _placeNotifier(
        notifier: notifier,
        listeners: listenersByNotifier[notifier.id] ?? const [],
      );
    }
    final notifierIds = {for (final notifier in notifiers) notifier.id};
    for (final consumer in consumers) {
      if (!notifierIds.contains(consumer.notifierId)) {
        _nodes.add(_placeBuilder(consumer));
      }
    }
    return GraphLayout(
      nodes: _nodes,
      edges: _edges,
      size: Size(
        metrics.builderX + metrics.nodeWidth + metrics.padding,
        _y + metrics.padding,
      ),
    );
  }

  /// Places [notifier] centered on its [listeners], placed below the
  /// previous group, and links them.
  void _placeNotifier({
    required NotifierInfo notifier,
    required List<ConsumerInfo> listeners,
  }) {
    final GraphMetrics(:nodeHeight, :nodeWidth, :gap, :padding) = metrics;
    final top = _y;
    final builders = [
      for (final consumer in listeners) _placeBuilder(consumer),
    ];
    if (builders.isEmpty) {
      _y += nodeHeight + gap;
    }
    final bottom = builders.isEmpty ? top + nodeHeight : _y - gap;
    final notifierNode = NotifierNode(
      notifier: notifier,
      rect: Rect.fromLTWH(
        padding,
        (top + bottom) / 2 - nodeHeight / 2,
        nodeWidth,
        nodeHeight,
      ),
    );
    _nodes
      ..add(notifierNode)
      ..addAll(builders);
    for (final builder in builders) {
      _edges.add(
        GraphEdge(
          from: notifierNode,
          to: builder,
          weight: builder.consumer.builds / maxBuilds,
        ),
      );
    }
    _y += gap;
  }

  /// The node of [consumer] at the next free height of the right column.
  BuilderNode _placeBuilder(ConsumerInfo consumer) {
    final node = BuilderNode(
      consumer: consumer,
      rect: Rect.fromLTWH(
        metrics.builderX,
        _y,
        metrics.nodeWidth,
        metrics.nodeHeight,
      ),
    );
    _y += metrics.nodeHeight + metrics.gap;
    return node;
  }
}
