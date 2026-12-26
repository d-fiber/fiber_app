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
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_align.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_side.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_sides.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_style.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// Draws [sides] along the outline of [shape] over [rect]: plain, dashed, dotted, doubled, carved, raised or wavy,
/// inside, centered on or outside the outline, in a color or a gradient.
///
/// Four equal sides follow any outline. Different sides are drawn one by one along the edges of a rectangle or a
/// rounded rectangle, the only shapes they are meant for; on any other shape, the top side is drawn all around.
///
/// ```dart
/// paintSides(canvas, sides: sides, shape: const PillShape(), rect: rect, textDirection: TextDirection.ltr);
/// ```
@internal
void paintSides({
  required Canvas canvas,
  required StrokeSides sides,
  required Shape? shape,
  required Rect rect,
  required TextDirection textDirection,
}) {
  final start = sides.start;
  final end = sides.end;
  final left = textDirection == TextDirection.ltr ? start : end;
  final right = textDirection == TextDirection.ltr ? end : start;
  final isEdgeShape = shape == null || shape is RectangleShape || shape is RoundedShape;
  final isBeveledInOut = <StrokeSide?>[
    sides.top,
    sides.bottom,
    start,
    end,
  ].any((side) => side?.style == StrokeStyle.inset || side?.style == StrokeStyle.outset);
  if ((sides.isUniform && !isBeveledInOut) || !isEdgeShape) {
    final side = sides.top ?? start ?? sides.bottom ?? end;
    if (side == null || !side.isVisible) return;
    strokeOutline(
      canvas: canvas,
      side: side,
      path: _outline(shape: shape, rect: rect, textDirection: textDirection),
      rect: rect,
      textDirection: textDirection,
    );
    return;
  }
  final outer = _outline(shape: shape, rect: rect, textDirection: textDirection);
  final center = rect.center;
  final edges = <_Edge>[
    _Edge(
      side: sides.top,
      sector: <Offset>[rect.topLeft, rect.topRight, center],
      from: rect.topLeft,
      to: rect.topRight,
      inward: const Offset(0, 1),
    ),
    _Edge(
      side: right,
      sector: <Offset>[rect.topRight, rect.bottomRight, center],
      from: rect.topRight,
      to: rect.bottomRight,
      inward: const Offset(-1, 0),
    ),
    _Edge(
      side: sides.bottom,
      sector: <Offset>[rect.bottomRight, rect.bottomLeft, center],
      from: rect.bottomRight,
      to: rect.bottomLeft,
      inward: const Offset(0, -1),
    ),
    _Edge(
      side: left,
      sector: <Offset>[rect.bottomLeft, rect.topLeft, center],
      from: rect.bottomLeft,
      to: rect.topLeft,
      inward: const Offset(1, 0),
    ),
  ];
  for (var index = 0; index < edges.length; index++) {
    final edge = edges[index];
    final side = edge.side;
    if (side == null || !side.isVisible) continue;
    final style = side.style ?? StrokeStyle.solid;
    final isLit = index == 1 || index == 2;
    final shaded = switch (style) {
      StrokeStyle.inset => side.copyWith(
        style: () => StrokeStyle.solid,
        fill: () => _shade(side: side, isLighter: isLit),
      ),
      StrokeStyle.outset => side.copyWith(
        style: () => StrokeStyle.solid,
        fill: () => _shade(side: side, isLighter: !isLit),
      ),
      _ => side,
    };
    final sector = Path()..addPolygon(_reach(sector: edge.sector, center: center, rect: rect), true);
    canvas
      ..save()
      ..clipPath(sector);
    if (shaded.style == StrokeStyle.solid || shaded.style == null) {
      strokeOutline(canvas: canvas, side: shaded, path: outer, rect: rect, textDirection: textDirection);
    } else {
      final width = shaded.width ?? 0;
      final inset = switch (shaded.align ?? StrokeAlign.inside) {
        StrokeAlign.inside => width / 2,
        StrokeAlign.center => 0.0,
        StrokeAlign.outside => -width / 2,
      };
      final line = Path()
        ..moveTo(edge.from.dx + edge.inward.dx * inset, edge.from.dy + edge.inward.dy * inset)
        ..lineTo(edge.to.dx + edge.inward.dx * inset, edge.to.dy + edge.inward.dy * inset);
      _strokeStyled(
        canvas: canvas,
        side: shaded.copyWith(align: () => StrokeAlign.center),
        path: line,
        rect: rect,
        textDirection: textDirection,
      );
    }
    canvas.restore();
  }
}

/// Strokes [path] with [side], placed inside, on or outside of the path as its align says.
///
/// ```dart
/// strokeOutline(canvas, side: side, path: path, rect: rect, textDirection: TextDirection.ltr);
/// ```
@internal
void strokeOutline({
  required Canvas canvas,
  required StrokeSide side,
  required Path path,
  required Rect rect,
  required TextDirection textDirection,
}) {
  if (!side.isVisible) return;
  final align = side.align ?? StrokeAlign.inside;
  if (align == StrokeAlign.center || (side.isHairline ?? false)) {
    _strokeStyled(canvas: canvas, side: side, path: path, rect: rect, textDirection: textDirection);
    return;
  }
  final doubled = side.copyWith(width: () => (side.width ?? 0) * 2, align: () => StrokeAlign.center);
  canvas.save();
  if (align == StrokeAlign.inside) {
    canvas.clipPath(path);
  } else {
    final reach = rect.inflate((side.width ?? 0) * 2 + (side.wave?.amplitude ?? 0) * 2);
    canvas.clipPath(Path.combine(PathOperation.difference, Path()..addRect(reach), path));
  }
  _strokeStyled(canvas: canvas, side: doubled, path: path, rect: rect, textDirection: textDirection);
  canvas.restore();
}

void _strokeStyled({
  required Canvas canvas,
  required StrokeSide side,
  required Path path,
  required Rect rect,
  required TextDirection textDirection,
}) {
  final width = (side.isHairline ?? false) ? 0.0 : side.width ?? 0;
  final paint = paintOf(fill: side.fill ?? const NoFill(), rect: rect, textDirection: textDirection)
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = side.cap ?? StrokeCap.butt
    ..strokeJoin = side.join ?? StrokeJoin.miter
    ..strokeMiterLimit = side.miterLimit ?? 4;
  switch (side.style ?? StrokeStyle.solid) {
    case StrokeStyle.none:
      return;
    case StrokeStyle.solid || StrokeStyle.inset || StrokeStyle.outset:
      canvas.drawPath(path, paint);
    case StrokeStyle.dashed:
      final pattern = side.dashPattern ?? <double>[math.max<double>(width, 1) * 3, math.max<double>(width, 1) * 2];
      canvas.drawPath(_dashed(path: path, pattern: pattern, offset: side.dashOffset ?? 0), paint);
    case StrokeStyle.dotted:
      final dot = math.max<double>(width, 1);
      canvas.drawPath(
        _dashed(path: path, pattern: side.dashPattern ?? <double>[0.01, dot * 2], offset: side.dashOffset ?? 0),
        paint..strokeCap = StrokeCap.round,
      );
    case StrokeStyle.doubleLine:
      canvas
        ..saveLayer(rect.inflate(width * 2), Paint())
        ..drawPath(path, paint)
        ..drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = width / 3
            ..blendMode = BlendMode.clear,
        )
        ..restore();
    case StrokeStyle.groove || StrokeStyle.ridge:
      final isGroove = side.style == StrokeStyle.groove;
      canvas
        ..drawPath(path, Paint.from(paint)..color = _toned(color: paint.color, isLighter: !isGroove))
        ..save()
        ..clipPath(path)
        ..drawPath(path, Paint.from(paint)..color = _toned(color: paint.color, isLighter: isGroove))
        ..restore();
    case StrokeStyle.wavy:
      final wave = side.wave;
      canvas.drawPath(
        wave == null ? path : _waved(path: path, amplitude: wave.amplitude, wavelength: wave.wavelength),
        paint,
      );
  }
}

Path _outline({required Shape? shape, required Rect rect, required TextDirection textDirection}) =>
    (shape ?? const RectangleShape()).pathOf(rect: rect, textDirection: textDirection);

Path _dashed({required Path path, required List<double> pattern, required double offset}) {
  final dashes = Path();
  final lengths = pattern.where((length) => length >= 0).toList();
  if (lengths.isEmpty || lengths.every((length) => length == 0)) return path;
  for (final metric in path.computeMetrics()) {
    var distance = -offset % lengths.fold<double>(0, (sum, length) => sum + length);
    var index = 0;
    var isDash = true;
    if (distance > 0) distance -= lengths.fold<double>(0, (sum, length) => sum + length);
    while (distance < metric.length) {
      final length = lengths[index % lengths.length];
      if (isDash) {
        final from = math.max<double>(distance, 0);
        final to = math.min(distance + math.max(length, 0.01), metric.length);
        if (to > from) dashes.addPath(metric.extractPath(from, to), Offset.zero);
      }
      distance += length;
      isDash = !isDash;
      index++;
    }
  }
  return dashes;
}

Path _waved({required Path path, required double amplitude, required double wavelength}) {
  final waved = Path();
  final step = math.max(wavelength / 16, 0.5);
  for (final metric in path.computeMetrics()) {
    var isFirst = true;
    for (var distance = 0.0; distance <= metric.length; distance += step) {
      final tangent = metric.getTangentForOffset(distance);
      if (tangent == null) continue;
      final normal = Offset(-tangent.vector.dy, tangent.vector.dx);
      final point = tangent.position + normal * (amplitude * math.sin(2 * math.pi * distance / wavelength));
      if (isFirst) {
        waved.moveTo(point.dx, point.dy);
        isFirst = false;
      } else {
        waved.lineTo(point.dx, point.dy);
      }
    }
    if (metric.isClosed) waved.close();
  }
  return waved;
}

List<Offset> _reach({required List<Offset> sector, required Offset center, required Rect rect}) {
  final far = rect.longestSide;
  Offset away(Offset point) {
    final direction = point - center;
    final distance = direction.distance;
    return distance == 0 ? point : center + direction / distance * (distance + far);
  }

  return <Offset>[away(sector[0]), away(sector[1]), sector[2]];
}

Color _toned({required Color color, required bool isLighter}) =>
    Color.lerp(color, isLighter ? const Color(0xFFFFFFFF) : const Color(0xFF000000), 0.35) ?? color;

ColorFill _shade({required StrokeSide side, required bool isLighter}) {
  final color = paintOf(fill: side.fill ?? const NoFill(), rect: Rect.zero, textDirection: TextDirection.ltr).color;
  return ColorFill(_toned(color: color, isLighter: isLighter));
}

final class _Edge {
  final StrokeSide? side;
  final List<Offset> sector;
  final Offset from;
  final Offset to;
  final Offset inward;

  const _Edge({required this.side, required this.sector, required this.from, required this.to, required this.inward});
}
