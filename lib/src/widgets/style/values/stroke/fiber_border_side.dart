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

import 'dart:ui';

import 'package:fiber_app/src/widgets/style/values/color/fiber_fill.dart';
import 'package:fiber_app/src/widgets/style/values/stroke/fiber_stroke_align.dart';
import 'package:fiber_app/src/widgets/style/values/stroke/fiber_stroke_style.dart';
import 'package:fiber_app/src/widgets/style/values/stroke/fiber_wave.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// One side of a border, or the whole outline of a shape: its paint, its width, its style and where it sits.
///
/// The paint is a `FiberFill`, so that a border is a color or a gradient alike:
///
/// ```dart
/// FiberBorderSide(fill: FiberFill.color(Theme.colors.outline.border), width: Theme.borders.thin);
/// FiberBorderSide(fill: FiberFill.gradient(gradient), style: FiberStrokeStyle.dashed, dashPattern: <double>[6, 4]);
/// ```
final class FiberBorderSide with Parity {
  /// What the line is painted with, a color or a gradient.
  final FiberFill? fill;

  /// The width of the line, in logical pixels.
  final double? width;

  /// Whether the line is solid, dashed, dotted, doubled, carved, raised or wavy.
  final FiberStrokeStyle? style;

  /// Where the line sits on the edge: inside, centered or outside.
  final FiberStrokeAlign? align;

  /// The lengths of the dashes and of the gaps that follow them, in turn, in logical pixels.
  final List<double>? dashPattern;

  /// How far along the dash pattern starts; changing it over time makes the dashes march.
  final double? dashOffset;

  /// The end of each dash: flat, round or square.
  final StrokeCap? cap;

  /// How the line turns a sharp corner: pointed, round or cut.
  final StrokeJoin? join;

  /// How long a pointed corner may grow before it is cut, as a multiple of the width.
  final double? miterLimit;

  /// Whether the line is one physical pixel wide, whatever the screen, in place of its width.
  final bool? isHairline;

  /// The wave of a wavy line.
  final FiberWave? wave;

  /// Each value left unset unless given.
  const FiberBorderSide({
    this.fill,
    this.width,
    this.style,
    this.align,
    this.dashPattern,
    this.dashOffset,
    this.cap,
    this.join,
    this.miterLimit,
    this.isHairline,
    this.wave,
  });

  /// Whether the side draws a line.
  bool get isVisible =>
      ((width ?? 0) > 0 || (isHairline ?? false)) && style != FiberStrokeStyle.none && (fill?.isVisible ?? false);

  /// The side between [a] and [b] at [t], from 0, [a], to 1, [b]; a missing
  /// side grows from or shrinks to no width.
  static FiberBorderSide? lerp(FiberBorderSide? a, FiberBorderSide? b, double t) {
    if (a == null && b == null) return null;
    final from = a ?? b!.copyWith(width: () => 0);
    final to = b ?? a!.copyWith(width: () => 0);
    final isFirstHalf = t < 0.5;
    return FiberBorderSide(
      fill: FiberFill.lerp(from.fill ?? const FiberFill.none(), to.fill ?? const FiberFill.none(), t),
      width: lerpDouble(from.width ?? 0, to.width ?? 0, t),
      style: isFirstHalf ? from.style : to.style,
      align: isFirstHalf ? from.align : to.align,
      dashPattern: isFirstHalf ? from.dashPattern : to.dashPattern,
      dashOffset: lerpDouble(from.dashOffset, to.dashOffset, t),
      cap: isFirstHalf ? from.cap : to.cap,
      join: isFirstHalf ? from.join : to.join,
      miterLimit: lerpDouble(from.miterLimit, to.miterLimit, t),
      isHairline: isFirstHalf ? from.isHairline : to.isHairline,
      wave: isFirstHalf ? from.wave : to.wave,
    );
  }

  /// These values with those given changed; a function given sets its value, to null too.
  FiberBorderSide copyWith({
    FiberFill? Function()? fill,
    double? Function()? width,
    FiberStrokeStyle? Function()? style,
    FiberStrokeAlign? Function()? align,
    List<double>? Function()? dashPattern,
    double? Function()? dashOffset,
    StrokeCap? Function()? cap,
    StrokeJoin? Function()? join,
    double? Function()? miterLimit,
    bool? Function()? isHairline,
    FiberWave? Function()? wave,
  }) => FiberBorderSide(
    fill: fill == null ? this.fill : fill(),
    width: width == null ? this.width : width(),
    style: style == null ? this.style : style(),
    align: align == null ? this.align : align(),
    dashPattern: dashPattern == null ? this.dashPattern : dashPattern(),
    dashOffset: dashOffset == null ? this.dashOffset : dashOffset(),
    cap: cap == null ? this.cap : cap(),
    join: join == null ? this.join : join(),
    miterLimit: miterLimit == null ? this.miterLimit : miterLimit(),
    isHairline: isHairline == null ? this.isHairline : isHairline(),
    wave: wave == null ? this.wave : wave(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  FiberBorderSide merge(FiberBorderSide? other) => other == null
      ? this
      : FiberBorderSide(
          fill: other.fill ?? fill,
          width: other.width ?? width,
          style: other.style ?? style,
          align: other.align ?? align,
          dashPattern: other.dashPattern ?? dashPattern,
          dashOffset: other.dashOffset ?? dashOffset,
          cap: other.cap ?? cap,
          join: other.join ?? join,
          miterLimit: other.miterLimit ?? miterLimit,
          isHairline: other.isHairline ?? isHairline,
          wave: other.wave ?? wave,
        );

  @override
  void props(ParityProps props) => props
    ..value('fill', fill)
    ..value('width', width)
    ..value('style', style)
    ..value('align', align)
    ..value('dashPattern', dashPattern)
    ..value('dashOffset', dashOffset)
    ..value('cap', cap)
    ..value('join', join)
    ..value('miterLimit', miterLimit)
    ..value('isHairline', isHairline)
    ..value('wave', wave);
}
