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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/values/design/color/shimmer_mode.dart';
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_align.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/shadow_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/stroke_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_front_painter.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_paint.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

/// Paints what lies under the content of a surface: its focus ring and its outer shadows, its background, its
/// light, its inner shadows and, unless it goes over the content, its border.
@internal
final class SurfaceBackPainter extends CustomPainter {
  /// What to paint.
  final SurfacePaint surface;

  /// Whether the background, its light and its inner shadows are painted, left to a painter inside a blur of the
  /// backdrop otherwise.
  final bool isBackgroundPainted;

  /// Whether the focus ring, the outer shadows and the border under the content are painted.
  final bool isOutsidePainted;

  /// A painter of [surface].
  SurfaceBackPainter({required this.surface, this.isBackgroundPainted = true, this.isOutsidePainted = true});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final look = surface.look;
    final direction = surface.textDirection;
    if (isOutsidePainted) {
      _paintFocusRing(canvas: canvas, rect: rect);
      final shadows = look.shadows;
      if (shadows != null) {
        paintOuterShadows(
          canvas: canvas,
          layers: shadows.outerLayers,
          shape: look.shape,
          rect: rect,
          textDirection: direction,
          isKnockedOut: surface.isShadowKnockedOut,
        );
      }
    }
    if (isBackgroundPainted) {
      final fill = look.fill;
      if (fill != null) {
        final area = surface.backgroundInset.deflateRect(rect);
        final outline = surface.outlineOf(rect);
        final path = surface.backgroundInset == EdgeInsets.zero
            ? outline
            : Path.combine(PathOperation.intersect, outline, surface.outlineOf(area));
        if (surface.isBackgroundIsolated) canvas.saveLayer(rect, Paint());
        paintFill(
          canvas: canvas,
          fill: fill,
          path: path,
          rect: area,
          textDirection: direction,
          images: surface.images,
          blendMode: surface.backgroundBlendMode,
        );
        if (surface.isBackgroundIsolated) canvas.restore();
      }
      _paintShimmer(canvas: canvas, rect: rect);
      final shadows = look.shadows;
      if (shadows != null) {
        paintInnerShadows(
          canvas: canvas,
          layers: shadows.innerLayers,
          shape: look.shape,
          rect: rect,
          textDirection: direction,
        );
      }
    }
    if (isOutsidePainted && !surface.isBorderOverContent) paintBorderOf(canvas: canvas, surface: surface, rect: rect);
  }

  void _paintFocusRing({required Canvas canvas, required Rect rect}) {
    final ring = surface.focusRing;
    final shown = surface.look.focusRing;
    if (ring == null || shown <= 0) return;
    final fill =
        ring.fill ??
        switch (ring.color) {
          final color? => Fill.color(color),
          null => null,
        };
    if (fill == null) return;
    final width = ring.width ?? 2;
    final innerWidth = ring.innerColor == null ? 0.0 : ring.innerWidth ?? width / 2;
    final offset = ring.offset ?? 0;
    final shape = ring.shape ?? surface.look.shape;
    Path outline(double inflate) =>
        (shape ?? const RectangleShape()).pathOf(rect: rect.inflate(inflate), textDirection: surface.textDirection);
    canvas.saveLayer(
      rect.inflate(offset + width + innerWidth + (ring.blurRadius ?? 0) * 3 + 1),
      Paint()..color = Color.fromRGBO(0, 0, 0, shown.clamp(0.0, 1.0)),
    );
    final innerColor = ring.innerColor;
    if (innerColor != null && innerWidth > 0) {
      strokeOutline(
        canvas: canvas,
        side: StrokeSide(fill: Fill.color(innerColor), width: innerWidth, align: StrokeAlign.center),
        path: outline(offset + innerWidth / 2),
        rect: rect,
        textDirection: surface.textDirection,
      );
    }
    final blur = ring.blurRadius ?? 0;
    if (blur > 0) {
      canvas.drawPath(
        outline(offset + innerWidth + width / 2),
        paintOf(fill: fill, rect: rect, textDirection: surface.textDirection)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigmaOf(blur)),
      );
    }
    strokeOutline(
      canvas: canvas,
      side: StrokeSide(fill: fill, width: width, style: ring.style, align: StrokeAlign.center),
      path: outline(offset + innerWidth + width / 2),
      rect: rect,
      textDirection: surface.textDirection,
    );
    canvas.restore();
  }

  void _paintShimmer({required Canvas canvas, required Rect rect}) {
    final shimmer = surface.shimmer;
    if (shimmer == null) return;
    final base = shimmer.baseColor ?? const Color(0x00000000);
    final light = shimmer.highlightColor ?? base;
    final progress = surface.shimmerProgress;
    final path = surface.outlineOf(rect);
    final paint = Paint();
    if (shimmer.mode == ShimmerMode.pulse) {
      paint.color = Color.lerp(base, light, 0.5 - 0.5 * math.cos(progress * 2 * math.pi)) ?? base;
    } else {
      final isDown = shimmer.direction == Axis.vertical;
      final sweep = (shimmer.isReversed ?? false) ? 1 - progress : progress;
      final center = -1 + 3 * sweep;
      paint.shader = LinearGradient(
        begin: isDown ? Alignment(0, center - 1) : Alignment(center - 1, 0),
        end: isDown ? Alignment(0, center + 1) : Alignment(center + 1, 0),
        colors: <Color>[base, light, base],
      ).createShader(rect);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(SurfaceBackPainter oldDelegate) => true;
}
