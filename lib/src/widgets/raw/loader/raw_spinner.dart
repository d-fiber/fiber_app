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

/// A loader that turns while something is under way, such as the action of a button, drawn by Fiber in any of the
/// kinds of [LoaderKind].
///
/// Every value left null takes the one around it: the size and the color of the icons, then the color of the text,
/// so that a spinner inside a button takes the color of its label. The buttons of Fiber show one while their action
/// runs, drawn from the indicator facet of their style; a screen shows one on its own this way:
///
/// ```dart
/// RawSpinner(kind: LoaderKind.dots, size: Theme.sizes.icon.standard, semanticLabel: S.common.loading);
/// ```
///
/// When the system asks for less motion, a spinner that is [isEssential] keeps turning, twice slower, since it is the
/// only sign that something is under way; any other one stands still.
final class RawSpinner extends StatefulWidget {
  /// How the spinner moves: an arc that turns when null.
  final LoaderKind? kind;

  /// The side of its square, or the length of a linear one, in logical pixels: the size of the icons around it when
  /// null, else 24.
  final double? size;

  /// The width of its strokes, the height of a linear one: a tenth of [size] when null.
  final double? strokeWidth;

  /// How its strokes end: round when null.
  final StrokeCap? strokeCap;

  /// The paint of the part that moves: [color] when null.
  final Fill? fill;

  /// The paint of the track under the part that moves, such as the full circle under the arc: none when null.
  final Fill? trackFill;

  /// The color of the part that moves when [fill] is null: the color of the icons around it, then of the text.
  final Color? color;

  /// The time of one turn: a second when null.
  final Duration? period;

  /// What a screen reader says of the spinner; nothing when null, as inside a button that says it already.
  final String? semanticLabel;

  /// Whether the spinner keeps turning, slower, when the system asks for less motion, as a loader that tells that
  /// something is under way must; it stands still when false.
  final bool isEssential;

  /// A spinner.
  const RawSpinner({
    super.key,
    this.kind,
    this.size,
    this.strokeWidth,
    this.strokeCap,
    this.fill,
    this.trackFill,
    this.color,
    this.period,
    this.semanticLabel,
    this.isEssential = true,
  });

  @override
  State<RawSpinner> createState() => _RawSpinnerState();
}

final class _RawSpinnerState extends State<RawSpinner> with SingleTickerProviderStateMixin {
  static const Duration _defaultPeriod = Duration(seconds: 1);
  static const double _defaultSize = 24;

  late final AnimationController _turn = AnimationController(vsync: this, duration: _period);

  bool _isMotionReduced = false;

  Duration get _period {
    final period = widget.period ?? _defaultPeriod;
    return _isMotionReduced ? period * 2 : period;
  }

  bool get _isTurning => !_isMotionReduced || widget.isEssential;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isMotionReduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _sync();
  }

  @override
  void didUpdateWidget(RawSpinner oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  /// Turns at the period of the moment, or stands still when the system asks for less motion and the spinner is
  /// not essential.
  void _sync() {
    if (!_isTurning) {
      _turn.stop();
      return;
    }
    if (_turn.duration != _period || !_turn.isAnimating) {
      _turn
        ..duration = _period
        ..repeat();
    }
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icons = context.dependOnInheritedWidgetOfExactType<IconTheme>()?.data;
    final size = widget.size ?? icons?.size ?? _defaultSize;
    final strokeWidth = widget.strokeWidth ?? size / 10;
    final kind = widget.kind ?? LoaderKind.circular;
    final color = widget.color ?? icons?.color ?? DefaultTextStyle.of(context).style.color ?? const Color(0xFF000000);
    final extent = kind == LoaderKind.linear ? Size(size, strokeWidth) : Size.square(size);
    Widget spinner = SizedBox.fromSize(
      size: extent,
      child: CustomPaint(
        painter: RawSpinnerPainter(
          kind: kind,
          turn: _turn,
          strokeWidth: strokeWidth,
          strokeCap: widget.strokeCap ?? StrokeCap.round,
          fill: widget.fill ?? Fill.color(color),
          trackFill: widget.trackFill,
          textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
        ),
      ),
    );
    final label = widget.semanticLabel;
    spinner = label == null ? ExcludeSemantics(child: spinner) : Semantics(label: label, child: spinner);
    return RepaintBoundary(child: spinner);
  }
}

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

  static const int _dots = 3;
  static const int _bars = 3;
  static const int _ticks = 8;
  static const int _waves = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final t = turn.value;
    switch (kind) {
      case LoaderKind.circular:
        _paintArc(canvas, rect, t: t, isWavy: false);
      case LoaderKind.wavy:
        _paintArc(canvas, rect, t: t, isWavy: true);
      case LoaderKind.linear:
        _paintLinear(canvas, rect, t: t);
      case LoaderKind.dots:
        _paintDots(canvas, rect, t: t);
      case LoaderKind.morphing:
        _paintMorphing(canvas, rect, t: t);
      case LoaderKind.pulse:
        _paintPulse(canvas, rect, t: t);
      case LoaderKind.bars:
        _paintBars(canvas, rect, t: t);
      case LoaderKind.ticks:
        _paintTicks(canvas, rect, t: t);
    }
  }

  Paint _stroke(Fill paint, Rect rect) => paintOf(paint, rect: rect, textDirection: textDirection)
    ..style = PaintingStyle.stroke
    ..strokeWidth = strokeWidth
    ..strokeCap = strokeCap;

  Paint _filled(Fill paint, Rect rect) => paintOf(paint, rect: rect, textDirection: textDirection);

  void _withOpacity(Canvas canvas, Rect rect, double opacity, void Function() paint) {
    canvas.saveLayer(rect.inflate(strokeWidth), Paint()..color = Color.fromRGBO(0, 0, 0, opacity.clamp(0.0, 1.0)));
    paint();
    canvas.restore();
  }

  void _paintArc(Canvas canvas, Rect rect, {required double t, required bool isWavy}) {
    final circle = rect.deflate(strokeWidth / 2);
    final track = trackFill;
    final sweep = math.pi * (0.75 + 0.5 * math.sin(2 * math.pi * t));
    final start = 2 * math.pi * t - math.pi / 2;
    if (!isWavy) {
      if (track != null) canvas.drawOval(circle, _stroke(track, rect));
      canvas.drawArc(circle, start, sweep, false, _stroke(fill, rect));
      return;
    }
    Path wave(double from, double length) {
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

    if (track != null) canvas.drawPath(wave(0, 2 * math.pi), _stroke(track, rect));
    canvas.drawPath(wave(start, sweep), _stroke(fill, rect));
  }

  void _paintLinear(Canvas canvas, Rect rect, {required double t}) {
    final track = trackFill;
    final y = rect.center.dy;
    final inset = strokeCap == StrokeCap.butt ? 0.0 : strokeWidth / 2;
    final left = rect.left + inset;
    final width = rect.width - 2 * inset;
    if (track != null) canvas.drawLine(Offset(left, y), Offset(left + width, y), _stroke(track, rect));
    final head = (t * 1.5).clamp(0.0, 1.0);
    final tail = (t * 1.5 - 0.5).clamp(0.0, 1.0);
    if (head <= tail) return;
    canvas.drawLine(Offset(left + width * tail, y), Offset(left + width * head, y), _stroke(fill, rect));
  }

  void _paintDots(Canvas canvas, Rect rect, {required double t}) {
    final radius = rect.width / (_dots * 3);
    for (var index = 0; index < _dots; index++) {
      final center = Offset(rect.left + radius * (1.5 + 3 * index), rect.center.dy);
      final phase = (t - index / _dots) % 1;
      final opacity = 0.3 + 0.7 * (0.5 + 0.5 * math.cos(2 * math.pi * phase));
      _withOpacity(canvas, rect, opacity, () => canvas.drawCircle(center, radius, _filled(fill, rect)));
    }
  }

  void _paintMorphing(Canvas canvas, Rect rect, {required double t}) {
    final side = rect.shortestSide * 0.8;
    final corner = side / 2 * (0.5 + 0.5 * math.sin(2 * math.pi * t));
    canvas
      ..save()
      ..translate(rect.center.dx, rect.center.dy)
      ..rotate(2 * math.pi * t);
    final shape = Rect.fromCenter(center: Offset.zero, width: side, height: side);
    canvas
      ..drawRRect(RRect.fromRectAndRadius(shape, Radius.circular(corner)), _filled(fill, rect))
      ..restore();
  }

  void _paintPulse(Canvas canvas, Rect rect, {required double t}) {
    final track = trackFill;
    if (track != null) canvas.drawCircle(rect.center, rect.shortestSide / 2, _filled(track, rect));
    _withOpacity(
      canvas,
      rect,
      1 - t,
      () => canvas.drawCircle(rect.center, rect.shortestSide / 2 * t, _filled(fill, rect)),
    );
  }

  void _paintBars(Canvas canvas, Rect rect, {required double t}) {
    final width = rect.width / (_bars * 2 - 1);
    for (var index = 0; index < _bars; index++) {
      final phase = (t - index / _bars) % 1;
      final height = rect.height * (0.35 + 0.65 * (0.5 + 0.5 * math.cos(2 * math.pi * phase)));
      final bar = Rect.fromLTWH(rect.left + width * 2 * index, rect.center.dy - height / 2, width, height);
      canvas.drawRRect(RRect.fromRectAndRadius(bar, Radius.circular(width / 2)), _filled(fill, rect));
    }
  }

  void _paintTicks(Canvas canvas, Rect rect, {required double t}) {
    final center = rect.center;
    final outer = rect.shortestSide / 2 - strokeWidth / 2;
    final inner = outer / 2;
    final lead = (t * _ticks).floor();
    for (var index = 0; index < _ticks; index++) {
      final angle = 2 * math.pi * index / _ticks - math.pi / 2;
      final direction = Offset(math.cos(angle), math.sin(angle));
      final age = (lead - index) % _ticks;
      _withOpacity(
        canvas,
        rect,
        1 - age / _ticks,
        () => canvas.drawLine(center + direction * inner, center + direction * outer, _stroke(fill, rect)),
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
