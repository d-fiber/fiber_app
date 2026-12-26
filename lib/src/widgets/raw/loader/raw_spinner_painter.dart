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
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/loader_kind.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:flutter/widgets.dart';

/// Paints one frame of a spinner of [kind], at the progress of [turn] through one period.
@visibleForTesting
final class RawSpinnerPainter extends CustomPainter {
  /// How the spinner moves.
  final LoaderKind kind;

  /// The progress through one period, from 0 to 1, again and again.
  final Animation<double> turn;

  /// The width of the strokes.
  final double strokeWidth;

  /// How the strokes end.
  final StrokeCap strokeCap;

  /// The paint of the part that moves.
  final Fill fill;

  /// The paint of the track, none when null.
  final Fill? trackFill;

  /// The direction gradients follow.
  final TextDirection textDirection;

  static const int _dots = 3;
  static const int _bars = 3;
  static const int _ticks = 8;
  static const int _waves = 8;

  /// A painter that repaints as [turn] moves.
  RawSpinnerPainter({
    required this.kind,
    required this.turn,
    required this.strokeWidth,
    required this.strokeCap,
    required this.fill,
    required this.trackFill,
    required this.textDirection,
  }) : super(repaint: turn);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final t = turn.value;
    switch (kind) {
      case LoaderKind.circular:
        _paintArc(canvas: canvas, rect: rect, t: t, isWavy: false);
      case LoaderKind.wavy:
        _paintArc(canvas: canvas, rect: rect, t: t, isWavy: true);
      case LoaderKind.linear:
        _paintLinear(canvas: canvas, rect: rect, t: t);
      case LoaderKind.dots:
        _paintDots(canvas: canvas, rect: rect, t: t);
      case LoaderKind.morphing:
        _paintMorphing(canvas: canvas, rect: rect, t: t);
      case LoaderKind.pulse:
        _paintPulse(canvas: canvas, rect: rect, t: t);
      case LoaderKind.bars:
        _paintBars(canvas: canvas, rect: rect, t: t);
      case LoaderKind.ticks:
        _paintTicks(canvas: canvas, rect: rect, t: t);
    }
  }

  Paint _stroke({required Fill paint, required Rect rect}) =>
      paintOf(fill: paint, rect: rect, textDirection: textDirection)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = strokeCap;

  Paint _filled({required Fill paint, required Rect rect}) =>
      paintOf(fill: paint, rect: rect, textDirection: textDirection);

  void _withOpacity({
    required Canvas canvas,
    required Rect rect,
    required double opacity,
    required void Function() paint,
  }) {
    canvas.saveLayer(rect.inflate(strokeWidth), Paint()..color = Color.fromRGBO(0, 0, 0, opacity.clamp(0.0, 1.0)));
    paint();
    canvas.restore();
  }

  void _paintArc({required Canvas canvas, required Rect rect, required double t, required bool isWavy}) {
    final circle = rect.deflate(strokeWidth / 2);
    final track = trackFill;
    final sweep = math.pi * (0.75 + 0.5 * math.sin(2 * math.pi * t));
    final start = 2 * math.pi * t - math.pi / 2;
    if (!isWavy) {
      if (track != null) canvas.drawOval(circle, _stroke(paint: track, rect: rect));
      canvas.drawArc(circle, start, sweep, false, _stroke(paint: fill, rect: rect));
      return;
    }
    Path wave({required double from, required double length}) {
      final path = Path();
      final steps = math.max(8, (length * 24).ceil());
      final center = circle.center;
      final radius = circle.shortestSide / 2 - strokeWidth / 2;
      for (var index = 0; index <= steps; index++) {
        final angle = from + length * index / steps;
        final r = radius + strokeWidth / 2 * math.sin(_waves * angle);
        final point = center + Offset(math.cos(angle) * r, math.sin(angle) * r);
        if (index == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      return path;
    }

    if (track != null) canvas.drawPath(wave(from: 0, length: 2 * math.pi), _stroke(paint: track, rect: rect));
    canvas.drawPath(wave(from: start, length: sweep), _stroke(paint: fill, rect: rect));
  }

  void _paintLinear({required Canvas canvas, required Rect rect, required double t}) {
    final track = trackFill;
    final y = rect.center.dy;
    final inset = strokeCap == StrokeCap.butt ? 0.0 : strokeWidth / 2;
    final left = rect.left + inset;
    final width = rect.width - 2 * inset;
    if (track != null) canvas.drawLine(Offset(left, y), Offset(left + width, y), _stroke(paint: track, rect: rect));
    final head = (t * 1.5).clamp(0.0, 1.0);
    final tail = (t * 1.5 - 0.5).clamp(0.0, 1.0);
    if (head <= tail) return;
    canvas.drawLine(Offset(left + width * tail, y), Offset(left + width * head, y), _stroke(paint: fill, rect: rect));
  }

  void _paintDots({required Canvas canvas, required Rect rect, required double t}) {
    final radius = rect.width / (_dots * 3);
    for (var index = 0; index < _dots; index++) {
      final center = Offset(rect.left + radius * (1.5 + 3 * index), rect.center.dy);
      final phase = (t - index / _dots) % 1;
      final opacity = 0.3 + 0.7 * (0.5 + 0.5 * math.cos(2 * math.pi * phase));
      _withOpacity(
        canvas: canvas,
        rect: rect,
        opacity: opacity,
        paint: () => canvas.drawCircle(center, radius, _filled(paint: fill, rect: rect)),
      );
    }
  }

  void _paintMorphing({required Canvas canvas, required Rect rect, required double t}) {
    final side = rect.shortestSide * 0.8;
    final corner = side / 2 * (0.5 + 0.5 * math.sin(2 * math.pi * t));
    canvas
      ..save()
      ..translate(rect.center.dx, rect.center.dy)
      ..rotate(2 * math.pi * t);
    final shape = Rect.fromCenter(center: Offset.zero, width: side, height: side);
    canvas
      ..drawRRect(RRect.fromRectAndRadius(shape, Radius.circular(corner)), _filled(paint: fill, rect: rect))
      ..restore();
  }

  void _paintPulse({required Canvas canvas, required Rect rect, required double t}) {
    final track = trackFill;
    if (track != null) canvas.drawCircle(rect.center, rect.shortestSide / 2, _filled(paint: track, rect: rect));
    _withOpacity(
      canvas: canvas,
      rect: rect,
      opacity: 1 - t,
      paint: () => canvas.drawCircle(rect.center, rect.shortestSide / 2 * t, _filled(paint: fill, rect: rect)),
    );
  }

  void _paintBars({required Canvas canvas, required Rect rect, required double t}) {
    final width = rect.width / (_bars * 2 - 1);
    for (var index = 0; index < _bars; index++) {
      final phase = (t - index / _bars) % 1;
      final height = rect.height * (0.35 + 0.65 * (0.5 + 0.5 * math.cos(2 * math.pi * phase)));
      final bar = Rect.fromLTWH(rect.left + width * 2 * index, rect.center.dy - height / 2, width, height);
      canvas.drawRRect(RRect.fromRectAndRadius(bar, Radius.circular(width / 2)), _filled(paint: fill, rect: rect));
    }
  }

  void _paintTicks({required Canvas canvas, required Rect rect, required double t}) {
    final center = rect.center;
    final outer = rect.shortestSide / 2 - strokeWidth / 2;
    final inner = outer / 2;
    final lead = (t * _ticks).floor();
    for (var index = 0; index < _ticks; index++) {
      final angle = 2 * math.pi * index / _ticks - math.pi / 2;
      final direction = Offset(math.cos(angle), math.sin(angle));
      final age = (lead - index) % _ticks;
      _withOpacity(
        canvas: canvas,
        rect: rect,
        opacity: 1 - age / _ticks,
        paint: () =>
            canvas.drawLine(center + direction * inner, center + direction * outer, _stroke(paint: fill, rect: rect)),
      );
    }
  }

  @override
  bool shouldRepaint(RawSpinnerPainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.strokeCap != strokeCap ||
      oldDelegate.fill != fill ||
      oldDelegate.trackFill != trackFill ||
      oldDelegate.textDirection != textDirection;
}
