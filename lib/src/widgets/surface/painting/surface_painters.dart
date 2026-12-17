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

import 'package:fiber_app/src/values/color/fiber_fill.dart';
import 'package:fiber_app/src/values/color/fiber_shimmer.dart';
import 'package:fiber_app/src/values/color/fiber_shimmer_mode.dart';
import 'package:fiber_app/src/values/shape/fiber_shape.dart';
import 'package:fiber_app/src/values/stroke/fiber_border_side.dart';
import 'package:fiber_app/src/values/stroke/fiber_border_sides.dart';
import 'package:fiber_app/src/values/stroke/fiber_stroke_align.dart';
import 'package:fiber_app/src/widgets/box/focus_ring/fiber_focus_ring_facet.dart';
import 'package:fiber_app/src/widgets/surface/look/surface_look.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/shadow_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/stroke_painting.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

/// A spot of feedback a surface paints over its content: a ripple, the glow under the pointer.
@internal
final class SurfaceSpot {
  /// Where the spot is centered.
  final Offset center;

  /// How far the spot reaches, the shorter side of the surface when null.
  final double? radius;

  /// The color of the spot, its opacity included.
  final Color color;

  /// Whether the spot fades out toward its edge, as a glow.
  final bool isSoft;

  /// Whether the spot is cut to the outline of the surface.
  final bool isClipped;

  /// The spot given.
  const SurfaceSpot({
    required this.center,
    required this.radius,
    required this.color,
    this.isSoft = false,
    this.isClipped = true,
  });
}

/// What the painters of a surface draw, worked out by the surface on each frame.
@internal
final class SurfacePaint {
  /// The values of the states the surface is in.
  final SurfaceLook look;

  /// The ring drawn around the surface while it shows its focus.
  final FiberFocusRingFacet? focusRing;

  /// The blend of the background with what lies under it.
  final BlendMode? backgroundBlendMode;

  /// Whether the background is painted in a layer of its own.
  final bool isBackgroundIsolated;

  /// How far inside the surface its background starts, for a background painted inside its border or its padding.
  final EdgeInsets backgroundInset;

  /// Whether the border is painted over the content rather than under it.
  final bool isBorderOverContent;

  /// How far outside the surface its border is drawn.
  final double borderOffset;

  /// More outlines drawn outside of the border, each outside the one before.
  final List<FiberBorderSides> rings;

  /// Whether no outer shadow shows under the surface.
  final bool isShadowKnockedOut;

  /// The light that sweeps over the surface while it loads, and where the sweep is, from 0 to 1, or null to show it
  /// still.
  final FiberShimmer? shimmer;

  /// Where the sweep of [shimmer] is, from 0 to 1.
  final double shimmerProgress;

  /// The spots of feedback, painted over the content.
  final List<SurfaceSpot> spots;

  /// The color of the highlight laid over the content.
  final Color? highlight;

  /// The direction the surface is laid out in.
  final TextDirection textDirection;

  /// The images the fills paint.
  final SurfaceImages images;

  /// What the painters draw.
  const SurfacePaint({
    required this.look,
    required this.textDirection,
    required this.images,
    this.focusRing,
    this.backgroundBlendMode,
    this.isBackgroundIsolated = false,
    this.backgroundInset = EdgeInsets.zero,
    this.isBorderOverContent = false,
    this.borderOffset = 0,
    this.rings = const <FiberBorderSides>[],
    this.isShadowKnockedOut = false,
    this.shimmer,
    this.shimmerProgress = 0,
    this.spots = const <SurfaceSpot>[],
    this.highlight,
  });

  /// The outline of the surface over [rect].
  Path outlineOf(Rect rect) => (look.shape ?? const FiberRectangleShape()).pathOf(rect, textDirection: textDirection);
}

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
  SurfaceBackPainter(this.surface, {this.isBackgroundPainted = true, this.isOutsidePainted = true});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final look = surface.look;
    final direction = surface.textDirection;
    if (isOutsidePainted) {
      _paintFocusRing(canvas, rect);
      final shadows = look.shadows;
      if (shadows != null) {
        paintOuterShadows(
          canvas,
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
          canvas,
          fill: fill,
          path: path,
          rect: area,
          textDirection: direction,
          images: surface.images,
          blendMode: surface.backgroundBlendMode,
        );
        if (surface.isBackgroundIsolated) canvas.restore();
      }
      _paintShimmer(canvas, rect);
      final shadows = look.shadows;
      if (shadows != null) {
        paintInnerShadows(canvas, layers: shadows.innerLayers, shape: look.shape, rect: rect, textDirection: direction);
      }
    }
    if (isOutsidePainted && !surface.isBorderOverContent) paintBorderOf(canvas, surface, rect);
  }

  void _paintFocusRing(Canvas canvas, Rect rect) {
    final ring = surface.focusRing;
    final shown = surface.look.focusRing;
    if (ring == null || shown <= 0) return;
    final fill =
        ring.fill ??
        switch (ring.color) {
          final color? => FiberFill.color(color),
          null => null,
        };
    if (fill == null) return;
    final width = ring.width ?? 2;
    final innerWidth = ring.innerColor == null ? 0.0 : ring.innerWidth ?? width / 2;
    final offset = ring.offset ?? 0;
    final shape = ring.shape ?? surface.look.shape;
    Path outline(double inflate) =>
        (shape ?? const FiberRectangleShape()).pathOf(rect.inflate(inflate), textDirection: surface.textDirection);
    canvas.saveLayer(
      rect.inflate(offset + width + innerWidth + (ring.blurRadius ?? 0) * 3 + 1),
      Paint()..color = Color.fromRGBO(0, 0, 0, shown.clamp(0.0, 1.0)),
    );
    final innerColor = ring.innerColor;
    if (innerColor != null && innerWidth > 0) {
      strokeOutline(
        canvas,
        side: FiberBorderSide(fill: FiberFill.color(innerColor), width: innerWidth, align: FiberStrokeAlign.center),
        path: outline(offset + innerWidth / 2),
        rect: rect,
        textDirection: surface.textDirection,
      );
    }
    final blur = ring.blurRadius ?? 0;
    if (blur > 0) {
      canvas.drawPath(
        outline(offset + innerWidth + width / 2),
        paintOf(fill, rect: rect, textDirection: surface.textDirection)
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, sigmaOf(blur)),
      );
    }
    strokeOutline(
      canvas,
      side: FiberBorderSide(fill: fill, width: width, style: ring.style, align: FiberStrokeAlign.center),
      path: outline(offset + innerWidth + width / 2),
      rect: rect,
      textDirection: surface.textDirection,
    );
    canvas.restore();
  }

  void _paintShimmer(Canvas canvas, Rect rect) {
    final shimmer = surface.shimmer;
    if (shimmer == null) return;
    final base = shimmer.baseColor ?? const Color(0x00000000);
    final light = shimmer.highlightColor ?? base;
    final progress = surface.shimmerProgress;
    final path = surface.outlineOf(rect);
    final paint = Paint();
    if (shimmer.mode == FiberShimmerMode.pulse) {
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

/// Paints what lies over the content of a surface: its highlight, its ripples and the glow under the pointer, cut to
/// its outline, and its border when it goes over the content.
@internal
final class SurfaceFrontPainter extends CustomPainter {
  /// What to paint.
  final SurfacePaint surface;

  /// Whether the border over the content is painted, left to an outer painter otherwise.
  final bool isBorderPainted;

  /// A painter of [surface].
  SurfaceFrontPainter(this.surface, {this.isBorderPainted = true});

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
    if (isBorderPainted && surface.isBorderOverContent) paintBorderOf(canvas, surface, rect);
  }

  @override
  bool shouldRepaint(SurfaceFrontPainter oldDelegate) => true;
}

/// Paints the border of [surface] over [rect], and its rings outside of it.
@internal
void paintBorderOf(Canvas canvas, SurfacePaint surface, Rect rect) {
  final sides = surface.look.sides;
  if (sides == null) return;
  final area = rect.inflate(surface.borderOffset);
  paintSides(canvas, sides: sides, shape: surface.look.shape, rect: area, textDirection: surface.textDirection);
  var reach = area;
  final widest = <double>[
    for (final side in <FiberBorderSide?>[sides.top, sides.bottom, sides.start, sides.end])
      if (side != null && side.isVisible && side.align != FiberStrokeAlign.inside) side.width ?? 0,
  ].fold<double>(0, math.max);
  reach = reach.inflate(widest);
  for (final ring in surface.rings) {
    final first = ring.top ?? ring.start ?? ring.bottom ?? ring.end;
    if (first == null) continue;
    final side = first.copyWith(align: () => FiberStrokeAlign.outside);
    final path = surface.outlineOf(reach);
    strokeOutline(canvas, side: side, path: path, rect: reach, textDirection: surface.textDirection);
    reach = reach.inflate(side.width ?? 0);
  }
}

/// The widths of the sides of [look], for a background painted inside its border.
@internal
EdgeInsets insetOfSides({required SurfaceLook look, required TextDirection textDirection}) {
  final sides = look.sides;
  if (sides == null) return EdgeInsets.zero;
  double widthOf(FiberBorderSide? side) =>
      side == null || !side.isVisible || side.align == FiberStrokeAlign.outside ? 0 : side.width ?? 0;
  final start = widthOf(sides.start);
  final end = widthOf(sides.end);
  return EdgeInsets.fromLTRB(
    textDirection == TextDirection.ltr ? start : end,
    widthOf(sides.top),
    textDirection == TextDirection.ltr ? end : start,
    widthOf(sides.bottom),
  );
}
