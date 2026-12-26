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

import 'package:fiber_app/src/values/design/geometry/adaptive_offset.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// A change of size, turn, slant or place of a widget, flat or in depth, drawn without moving the layout around it.
///
/// ```dart
/// Transformation(scale: 0.97);
/// Transformation(rotationY: 0.5, perspective: 0.002);
/// ```
final class Transformation with Parity {
  /// The size as a factor, on both axes: 0.9 shrinks the widget by 10 %.
  final double? scale;

  /// The size across as a factor, times [scale].
  final double? scaleX;

  /// The size down as a factor, times [scale].
  final double? scaleY;

  /// The turn in the plane of the screen, in turns clockwise: 0.25 is a quarter turn.
  final double? rotationTurns;

  /// The tilt around the axis across, in turns: the top leans back as it grows.
  final double? rotationX;

  /// The turn around the axis down, in turns: 0.5 shows the back of a card.
  final double? rotationY;

  /// The slant across, in turns: the top slides toward the end.
  final double? skewX;

  /// The slant down, in turns.
  final double? skewY;

  /// The move, in logical pixels or as a share of the size.
  final AdaptiveOffset? translation;

  /// The move toward the viewer, in logical pixels, seen with a perspective.
  final double? translationZ;

  /// How strong the depth looks: 0.001 is soft, 0.01 is strong; flat when null.
  final double? perspective;

  /// The point the widget turns and grows around, its center when null.
  final AlignmentGeometry? origin;

  /// Whether a touch follows the widget where it is drawn, true when null.
  final bool? isHitTestTransformed;

  /// Whether the back of the widget shows once it turns away, true when null.
  final bool? isBackfaceVisible;

  /// No change.
  static const Transformation identity = Transformation();

  /// Each value left unset unless given.
  const Transformation({
    this.scale,
    this.scaleX,
    this.scaleY,
    this.rotationTurns,
    this.rotationX,
    this.rotationY,
    this.skewX,
    this.skewY,
    this.translation,
    this.translationZ,
    this.perspective,
    this.origin,
    this.isHitTestTransformed,
    this.isBackfaceVisible,
  });

  /// The matrix that draws this change for a widget of [size] in
  /// [textDirection], around [origin].
  Matrix4 toMatrix({required Size size, required TextDirection textDirection}) {
    final pivot = (origin ?? Alignment.center).resolve(textDirection).alongSize(size);
    final move = (translation ?? AdaptiveOffset.zero).resolve(size: size, textDirection: textDirection);
    final scale = this.scale ?? 1;
    final matrix = Matrix4.identity();
    final perspective = this.perspective;
    if (perspective != null) matrix.setEntry(3, 2, perspective);
    matrix
      ..translateByDouble(pivot.dx + move.dx, pivot.dy + move.dy, translationZ ?? 0, 1)
      ..rotateX((rotationX ?? 0) * 2 * math.pi)
      ..rotateY((rotationY ?? 0) * 2 * math.pi)
      ..rotateZ((rotationTurns ?? 0) * 2 * math.pi)
      ..multiply(Matrix4.skew(math.tan((skewX ?? 0) * 2 * math.pi), math.tan((skewY ?? 0) * 2 * math.pi)))
      ..scaleByDouble(scale * (scaleX ?? 1), scale * (scaleY ?? 1), 1, 1)
      ..translateByDouble(-pivot.dx, -pivot.dy, 0, 1);
    return matrix;
  }

  /// Whether a widget drawn with [matrix] shows its back.
  static bool isBackfaceShown(Matrix4 matrix) => matrix.entry(2, 2) < 0;

  /// The change between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory Transformation.lerp({required Transformation a, required Transformation b, required double t}) {
    final isFirstHalf = t < 0.5;
    final fromMove = a.translation;
    final toMove = b.translation;
    return Transformation(
      scale: _lerp(a: a.scale, b: b.scale, neutral: 1, t: t),
      scaleX: _lerp(a: a.scaleX, b: b.scaleX, neutral: 1, t: t),
      scaleY: _lerp(a: a.scaleY, b: b.scaleY, neutral: 1, t: t),
      rotationTurns: _lerp(a: a.rotationTurns, b: b.rotationTurns, neutral: 0, t: t),
      rotationX: _lerp(a: a.rotationX, b: b.rotationX, neutral: 0, t: t),
      rotationY: _lerp(a: a.rotationY, b: b.rotationY, neutral: 0, t: t),
      skewX: _lerp(a: a.skewX, b: b.skewX, neutral: 0, t: t),
      skewY: _lerp(a: a.skewY, b: b.skewY, neutral: 0, t: t),
      translation: fromMove == null && toMove == null
          ? null
          : AdaptiveOffset.lerp(a: fromMove ?? AdaptiveOffset.zero, b: toMove ?? AdaptiveOffset.zero, t: t),
      translationZ: _lerp(a: a.translationZ, b: b.translationZ, neutral: 0, t: t),
      perspective: _lerp(a: a.perspective, b: b.perspective, neutral: 0, t: t),
      origin: AlignmentGeometry.lerp(a.origin, b.origin, t),
      isHitTestTransformed: isFirstHalf ? a.isHitTestTransformed : b.isHitTestTransformed,
      isBackfaceVisible: isFirstHalf ? a.isBackfaceVisible : b.isBackfaceVisible,
    );
  }

  static double? _lerp({required double? a, required double? b, required double neutral, required double t}) =>
      a == null && b == null ? null : (a ?? neutral) + ((b ?? neutral) - (a ?? neutral)) * t;

  /// These values with those given changed; a function given sets its value, to null too.
  Transformation copyWith({
    double? Function()? scale,
    double? Function()? scaleX,
    double? Function()? scaleY,
    double? Function()? rotationTurns,
    double? Function()? rotationX,
    double? Function()? rotationY,
    double? Function()? skewX,
    double? Function()? skewY,
    AdaptiveOffset? Function()? translation,
    double? Function()? translationZ,
    double? Function()? perspective,
    AlignmentGeometry? Function()? origin,
    bool? Function()? isHitTestTransformed,
    bool? Function()? isBackfaceVisible,
  }) => Transformation(
    scale: scale == null ? this.scale : scale(),
    scaleX: scaleX == null ? this.scaleX : scaleX(),
    scaleY: scaleY == null ? this.scaleY : scaleY(),
    rotationTurns: rotationTurns == null ? this.rotationTurns : rotationTurns(),
    rotationX: rotationX == null ? this.rotationX : rotationX(),
    rotationY: rotationY == null ? this.rotationY : rotationY(),
    skewX: skewX == null ? this.skewX : skewX(),
    skewY: skewY == null ? this.skewY : skewY(),
    translation: translation == null ? this.translation : translation(),
    translationZ: translationZ == null ? this.translationZ : translationZ(),
    perspective: perspective == null ? this.perspective : perspective(),
    origin: origin == null ? this.origin : origin(),
    isHitTestTransformed: isHitTestTransformed == null ? this.isHitTestTransformed : isHitTestTransformed(),
    isBackfaceVisible: isBackfaceVisible == null ? this.isBackfaceVisible : isBackfaceVisible(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  Transformation merge(Transformation? other) => other == null
      ? this
      : Transformation(
          scale: other.scale ?? scale,
          scaleX: other.scaleX ?? scaleX,
          scaleY: other.scaleY ?? scaleY,
          rotationTurns: other.rotationTurns ?? rotationTurns,
          rotationX: other.rotationX ?? rotationX,
          rotationY: other.rotationY ?? rotationY,
          skewX: other.skewX ?? skewX,
          skewY: other.skewY ?? skewY,
          translation: other.translation ?? translation,
          translationZ: other.translationZ ?? translationZ,
          perspective: other.perspective ?? perspective,
          origin: other.origin ?? origin,
          isHitTestTransformed: other.isHitTestTransformed ?? isHitTestTransformed,
          isBackfaceVisible: other.isBackfaceVisible ?? isBackfaceVisible,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'scale', value: scale)
    ..value(name: 'scaleX', value: scaleX)
    ..value(name: 'scaleY', value: scaleY)
    ..value(name: 'rotationTurns', value: rotationTurns)
    ..value(name: 'rotationX', value: rotationX)
    ..value(name: 'rotationY', value: rotationY)
    ..value(name: 'skewX', value: skewX)
    ..value(name: 'skewY', value: skewY)
    ..value(name: 'translation', value: translation)
    ..value(name: 'translationZ', value: translationZ)
    ..value(name: 'perspective', value: perspective)
    ..value(name: 'origin', value: origin)
    ..value(name: 'isHitTestTransformed', value: isHitTestTransformed)
    ..value(name: 'isBackfaceVisible', value: isBackfaceVisible);
}
