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
import 'package:flutter/rendering.dart';

/// Paints the edges of a [GraphLayout] as curves from the right side of each
/// notifier to the left side of each builder.
///
/// An edge is thicker and more opaque the more its builder was built, and
/// takes the color of the last rebuild reason of the builder, or [color]
/// without one.
final class GraphEdgesPainter extends CustomPainter {
  /// The graph whose edges are painted.
  final GraphLayout layout;

  /// The color of the edges whose builder has no last rebuild.
  final Color color;

  /// A painter of the edges of [layout].
  GraphEdgesPainter({required this.layout, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.stroke;
    for (final edge in layout.edges) {
      final start = edge.from.rect.centerRight;
      final end = edge.to.rect.centerLeft;
      final halfWidth = (end.dx - start.dx) / 2;
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..cubicTo(
          start.dx + halfWidth,
          start.dy,
          end.dx - halfWidth,
          end.dy,
          end.dx,
          end.dy,
        );
      canvas.drawPath(
        path,
        paint
          ..strokeWidth = 1 + edge.weight * 5
          ..color = (edge.to.consumer.lastRebuild?.reason.color ?? color)
              .withValues(alpha: 0.35 + edge.weight * 0.5),
      );
    }
  }

  @override
  bool shouldRepaint(GraphEdgesPainter oldDelegate) =>
      oldDelegate.layout != layout || oldDelegate.color != color;
}
