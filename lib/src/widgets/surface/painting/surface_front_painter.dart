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

import 'package:fiber_app/src/values/design/stroke/stroke_align.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_app/src/widgets/surface/look/surface_look.dart';
import 'package:fiber_app/src/widgets/surface/painting/stroke_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_paint.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

/// Paints what lies over the content of a surface: its highlight, its ripples and the glow under the pointer, cut to
/// its outline, and its border when it goes over the content.
@internal
final class SurfaceFrontPainter extends CustomPainter {
  /// What to paint.
  final SurfacePaint surface;

  /// Whether the border over the content is painted, left to an outer painter otherwise.
  final bool isBorderPainted;

  /// A painter of [surface].
  SurfaceFrontPainter({required this.surface, this.isBorderPainted = true});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final overlay = surface.look.overlay;
    final highlight = surface.highlight;
    if ((overlay != null && overlay.a > 0) || (highlight != null && highlight.a > 0) || surface.spots.isNotEmpty) {
      final outline = surface.outlineOf(rect);
      canvas
        ..save()
        ..clipPath(outline);
      if (overlay != null && overlay.a > 0) canvas.drawPath(outline, Paint()..color = overlay);
      if (highlight != null && highlight.a > 0) canvas.drawPath(outline, Paint()..color = highlight);
      for (final spot in surface.spots.where((spot) => spot.isClipped)) {
        final radius = spot.radius ?? size.shortestSide;
        final paint = Paint()..color = spot.color;
        if (spot.isSoft) {
          paint.shader = RadialGradient(colors: <Color>[spot.color, spot.color.withValues(alpha: 0)])
              .createShader(Rect.fromCircle(center: spot.center, radius: radius));
        }
        canvas.drawCircle(spot.center, radius, paint);
      }
      canvas.restore();
      for (final spot in surface.spots.where((spot) => !spot.isClipped)) {
        canvas.drawCircle(spot.center, spot.radius ?? size.shortestSide, Paint()..color = spot.color);
      }
    }
    if (isBorderPainted && surface.isBorderOverContent) paintBorderOf(canvas: canvas, surface: surface, rect: rect);
  }

  @override
  bool shouldRepaint(SurfaceFrontPainter oldDelegate) => true;
}

/// Paints the border of [surface] over [rect], and its rings outside of it.
@internal
void paintBorderOf({required Canvas canvas, required SurfacePaint surface, required Rect rect}) {
  final sides = surface.look.sides;
  if (sides == null) return;
  final area = rect.inflate(surface.borderOffset);
  paintSides(canvas: canvas, sides: sides, shape: surface.look.shape, rect: area, textDirection: surface.textDirection);
  var reach = area;
  final widest = <double>[
    for (final side in <StrokeSide?>[sides.top, sides.bottom, sides.start, sides.end])
      if (side != null && side.isVisible && side.align != StrokeAlign.inside) side.width ?? 0,
  ].fold<double>(0, math.max);
  reach = reach.inflate(widest);
  for (final ring in surface.rings) {
    final first = ring.top ?? ring.start ?? ring.bottom ?? ring.end;
    if (first == null) continue;
    final side = first.copyWith(align: () => StrokeAlign.outside);
    final path = surface.outlineOf(reach);
    strokeOutline(canvas: canvas, side: side, path: path, rect: reach, textDirection: surface.textDirection);
    reach = reach.inflate(side.width ?? 0);
  }
}

/// The widths of the sides of [look], for a background painted inside its border.
@internal
EdgeInsets insetOfSides({required SurfaceLook look, required TextDirection textDirection}) {
  final sides = look.sides;
  if (sides == null) return EdgeInsets.zero;
  double widthOf(StrokeSide? side) =>
      side == null || !side.isVisible || side.align == StrokeAlign.outside ? 0 : side.width ?? 0;
  final start = widthOf(sides.start);
  final end = widthOf(sides.end);
  return EdgeInsets.fromLTRB(
    textDirection == TextDirection.ltr ? start : end,
    widthOf(sides.top),
    textDirection == TextDirection.ltr ? end : start,
    widthOf(sides.bottom),
  );
}
