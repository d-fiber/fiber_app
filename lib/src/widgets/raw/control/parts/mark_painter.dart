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

import 'package:fiber_app/src/values/design/shape/shape_path.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/mark.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

/// Paints the mark of a checkbox or a radio button, drawn along its line up to [progress], so that a check writes
/// itself as it appears.
///
/// ```dart
/// CustomPaint(painter: MarkPainter(mark: Mark.check, color: color, strokeWidth: 2, progress: 1));
/// ```
@internal
final class MarkPainter extends CustomPainter {
  /// The kind of the mark.
  final Mark mark;

  /// The outline of a [Mark.custom] mark.
  final ShapePath? path;

  /// The color of the mark.
  final Color color;

  /// The width of the line of the mark.
  final double strokeWidth;

  /// How much of the mark shows, from 0 to 1.
  final double progress;

  /// The direction the text reads in, which a custom outline may follow.
  final TextDirection? textDirection;

  /// A painter of [mark].
  const MarkPainter({
    required this.mark,
    required this.color,
    required this.strokeWidth,
    required this.progress,
    this.path,
    this.textDirection,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    switch (mark) {
      case Mark.none:
        return;
      case Mark.dot:
        final radius = size.shortestSide / 2 * progress.clamp(0, 1);
        canvas.drawCircle(rect.center, radius, paint..style = PaintingStyle.fill);
      case Mark.custom:
        final outline = path?.pathOf(rect: rect, textDirection: textDirection);
        if (outline != null) canvas.drawPath(_part(outline), paint..style = PaintingStyle.fill);
      case Mark.check:
        canvas.drawPath(
          _part(
            Path()
              ..moveTo(size.width * 0.22, size.height * 0.52)
              ..lineTo(size.width * 0.42, size.height * 0.72)
              ..lineTo(size.width * 0.78, size.height * 0.30),
          ),
          paint,
        );
      case Mark.dash:
        canvas.drawPath(
          _part(
            Path()
              ..moveTo(size.width * 0.25, size.height / 2)
              ..lineTo(size.width * 0.75, size.height / 2),
          ),
          paint,
        );
      case Mark.cross:
        canvas
          ..drawPath(
            _part(
              Path()
                ..moveTo(size.width * 0.28, size.height * 0.28)
                ..lineTo(size.width * 0.72, size.height * 0.72),
            ),
            paint,
          )
          ..drawPath(
            _part(
              Path()
                ..moveTo(size.width * 0.72, size.height * 0.28)
                ..lineTo(size.width * 0.28, size.height * 0.72),
            ),
            paint,
          );
    }
  }

  /// The first [progress] of [path], along its length.
  Path _part(Path path) {
    if (progress >= 1) return path;
    final metrics = path.computeMetrics().toList();
    final total = metrics.fold<double>(0, (sum, metric) => sum + metric.length);
    var left = total * progress;
    final drawn = Path();
    for (final metric in metrics) {
      if (left <= 0) break;
      final length = left < metric.length ? left : metric.length;
      drawn.addPath(metric.extractPath(0, length), Offset.zero);
      left -= length;
    }
    return drawn;
  }

  @override
  bool shouldRepaint(MarkPainter oldDelegate) =>
      oldDelegate.mark != mark ||
      oldDelegate.path != path ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.progress != progress ||
      oldDelegate.textDirection != textDirection;
}
