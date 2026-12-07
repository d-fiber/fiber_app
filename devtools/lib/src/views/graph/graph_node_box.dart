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

import 'package:fiber_provider_devtools/src/controller/graph/graph_node.dart';
import 'package:fiber_provider_devtools/src/model/stats/consumer_info.dart';
import 'package:fiber_provider_devtools/src/model/stats/notifier_info.dart';
import 'package:fiber_provider_devtools/src/views/style/style_tokens.dart';
import 'package:flutter/material.dart';

/// The box of a graph node: its label, a line of counters, and the details
/// in a tooltip.
///
/// A notifier box is rounded and outlined in red when it made useless
/// notifies; a builder box is outlined in the color of its last rebuild
/// reason.
final class GraphNodeBox extends StatelessWidget {
  /// The node drawn.
  final GraphNode node;

  /// The box of [node].
  const GraphNodeBox({super.key, required this.node});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appearance = _NodeAppearance.of(node: node, theme: theme);
    return Tooltip(
      message: appearance.tooltip,
      child: Container(
        key: Key('graph-node-${node.key.value}'),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border.all(color: appearance.borderColor, width: 2),
          borderRadius: BorderRadius.circular(appearance.cornerRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              node.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            Text(
              appearance.subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: theme.hintColor),
            ),
          ],
        ),
      ),
    );
  }
}

/// How a node box looks, which depends on what the node stands for.
final class _NodeAppearance {
  final Color borderColor;
  final double cornerRadius;
  final String subtitle;
  final String tooltip;

  const _NodeAppearance({
    required this.borderColor,
    required this.cornerRadius,
    required this.subtitle,
    required this.tooltip,
  });

  factory _NodeAppearance.of({
    required GraphNode node,
    required ThemeData theme,
  }) => switch (node) {
    NotifierNode(:final notifier) => _NodeAppearance.notifier(
      notifier: notifier,
      theme: theme,
    ),
    BuilderNode(:final consumer) => _NodeAppearance.builder(
      consumer: consumer,
      theme: theme,
    ),
  };

  factory _NodeAppearance.notifier({
    required NotifierInfo notifier,
    required ThemeData theme,
  }) => _NodeAppearance(
    borderColor: notifier.uselessNotifies > 0
        ? uselessColor
        : theme.colorScheme.primary,
    cornerRadius: 22,
    subtitle:
        '${notifier.notifies} notifies, '
        '${notifier.uselessNotifies} useless',
    tooltip: [
      notifier.label,
      for (final site in notifier.uselessSites)
        'useless ×${site.count} ${site.origin}',
    ].join('\n'),
  );

  factory _NodeAppearance.builder({
    required ConsumerInfo consumer,
    required ThemeData theme,
  }) {
    final lastRebuild = consumer.lastRebuild;
    return _NodeAppearance(
      borderColor: lastRebuild?.reason.color ?? theme.dividerColor,
      cornerRadius: 6,
      subtitle:
          '${consumer.builds} builds, ${consumer.skippedNotifies} skipped'
          '${consumer.hasSelect ? '' : ', no select'}',
      tooltip: [
        consumer.widgetType,
        ?consumer.location,
        if (lastRebuild != null) 'last: ${lastRebuild.message}',
        ...consumer.hints,
      ].join('\n'),
    );
  }
}
