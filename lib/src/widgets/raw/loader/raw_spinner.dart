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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_app/src/widgets/facets/family/inputs/indicator/loader_kind.dart';
import 'package:fiber_app/src/widgets/raw/loader/raw_spinner_painter.dart';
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
