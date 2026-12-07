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

import 'dart:ui' show Rect;

import 'package:fiber_provider_devtools/src/controller/graph/graph_node_key.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';

/// A box of the graph, placed by `computeGraphLayout`: a [NotifierNode] in
/// the left column or a [BuilderNode] in the right one, each with its stats.
sealed class GraphNode {
  /// Where the box is drawn, in logical pixels from the top left of the
  /// graph.
  final Rect rect;

  /// A node drawn in [rect].
  const GraphNode(this.rect);

  /// The identity of the node in the graph.
  GraphNodeKey get key;

  /// The name written in the box.
  String get label;
}

/// The node of a notifier, in the left column.
final class NotifierNode extends GraphNode {
  /// The stats of the notifier.
  final NotifierInfo notifier;

  /// The node of [notifier] drawn in [rect].
  const NotifierNode({required this.notifier, required Rect rect})
    : super(rect);

  @override
  GraphNodeKey get key => GraphNodeKey.notifier(notifier.id);

  @override
  String get label => notifier.label;
}

/// The node of a `ProviderBuilder`, in the right column.
final class BuilderNode extends GraphNode {
  /// The stats of the builder.
  final ConsumerInfo consumer;

  /// The node of [consumer] drawn in [rect].
  const BuilderNode({required this.consumer, required Rect rect}) : super(rect);

  @override
  GraphNodeKey get key => GraphNodeKey.builder(consumer.id);

  @override
  String get label => consumer.label;
}
