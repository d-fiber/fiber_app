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

/// The sizes of the graph, in logical pixels.
///
/// ```dart
/// computeGraphLayout(stats, metrics: const GraphMetrics(nodeWidth: 200));
/// ```
final class GraphMetrics {
  /// The width of every box.
  final double nodeWidth;

  /// The height of every box.
  final double nodeHeight;

  /// The vertical space between two boxes, and between two notifier groups.
  final double gap;

  /// The horizontal space between the two columns, where the edges run.
  final double columnGap;

  /// The margin around the whole graph.
  final double padding;

  /// Sizes that fit a label of about 30 characters per box.
  const GraphMetrics({
    this.nodeWidth = 240,
    this.nodeHeight = 52,
    this.gap = 12,
    this.columnGap = 160,
    this.padding = 16,
  });

  /// The left side of the builder column.
  double get builderX => padding + nodeWidth + columnGap;
}
