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

import 'package:fiber_provider_devtools/src/controller/graph/graph_layout.dart';
import 'package:fiber_provider_devtools/src/controller/provider_controller.dart';
import 'package:fiber_provider_devtools/src/views/graph/graph_edges_painter.dart';
import 'package:fiber_provider_devtools/src/views/graph/graph_node_box.dart';
import 'package:fiber_provider_devtools/src/views/widgets/empty_message.dart';
import 'package:fiber_provider_devtools/src/views/widgets/labeled_checkbox.dart';
import 'package:flutter/material.dart';

/// The notifiers on the left, linked to the builders listening to them on
/// the right, in a view that zooms and pans.
///
/// Disposed builders are hidden until the user asks for them.
final class GraphView extends StatelessWidget {
  /// The state holding the stats and the graph built from them.
  final ProviderController controller;

  /// The graph of the stats of [controller].
  const GraphView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final stats = controller.stats;
    final layout = controller.graphLayout;
    if (stats == null ||
        layout == null ||
        (stats.consumers.isEmpty && stats.notifiers.isEmpty)) {
      return const EmptyMessage(message: 'Nothing to draw yet.');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabeledCheckbox(
          key: const Key('graph-disposed'),
          label: 'Show disposed builders',
          value: controller.showsDisposedBuilders,
          onChanged: (value) => controller.showsDisposedBuilders = value,
        ),
        Expanded(
          child: InteractiveViewer(
            constrained: false,
            boundaryMargin: const EdgeInsets.all(200),
            minScale: 0.3,
            maxScale: 2,
            child: _GraphCanvas(layout),
          ),
        ),
      ],
    );
  }
}

final class _GraphCanvas extends StatelessWidget {
  final GraphLayout layout;

  const _GraphCanvas(this.layout);

  @override
  Widget build(BuildContext context) {
    return SizedBox.fromSize(
      size: layout.size,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: GraphEdgesPainter(
                layout: layout,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          for (final node in layout.nodes)
            Positioned.fromRect(
              rect: node.rect,
              child: GraphNodeBox(node: node),
            ),
        ],
      ),
    );
  }
}
