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

import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// A change of the colors of what a widget draws: brightness, contrast, saturation, hue, grey, sepia, inversion and
/// opacity, as the `filter` of CSS.
///
/// Unlike a `ColorFilter`, it blends from one value to another, so that a widget can fade to grey when it is disabled:
///
/// ```dart
/// EffectsFacet(
///   colorAdjust: States<ColorAdjust>(normal: ColorAdjust(), disabled: ColorAdjust(grayscale: 1)),
/// );
/// ```
///
/// The changes apply in the order of the fields.
final class ColorAdjust with Parity {
  /// The brightness as a factor: 1 keeps it, 0 is black, 1.5 is brighter.
  final double? brightness;

  /// The contrast as a factor: 1 keeps it, 0 is plain grey.
  final double? contrast;

  /// The saturation as a factor: 1 keeps it, 0 is grey, 2 is vivid.
  final double? saturation;

  /// The turn of every hue around the color wheel, in turns.
  final double? hueRotateTurns;

  /// How grey the colors turn, from 0, as they are, to 1, fully grey.
  final double? grayscale;

  /// How brown and old the colors turn, from 0 to 1.
  final double? sepia;

  /// How far the colors turn to their opposites, from 0 to 1.
  final double? invert;

  /// The opacity as a factor, from 0, invisible, to 1, as it is.
  final double? opacity;

  /// No change.
  static const ColorAdjust identity = ColorAdjust();

  static const List<double> _identityMatrix = <double>[1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0];

  /// Each value left unset unless given.
  const ColorAdjust({
    this.brightness,
    this.contrast,
    this.saturation,
    this.hueRotateTurns,
    this.grayscale,
    this.sepia,
    this.invert,
    this.opacity,
  });

  /// Whether it changes nothing.
  bool get isIdentity {
    final matrix = toMatrix();
    for (var index = 0; index < matrix.length; index++) {
      if (matrix[index] != _identityMatrix[index]) return false;
    }
    return true;
  }

  /// The color matrix of Flutter that makes this change: 20 values, row
  /// after row, the offsets on the scale of 0 to 255.
  List<double> toMatrix() {
    var matrix = _identityMatrix;
    final brightness = this.brightness;
    if (brightness != null) matrix = _times(a: _scale(brightness), b: matrix);
    final contrast = this.contrast;
    if (contrast != null) {
      final offset = (0.5 - 0.5 * contrast) * 255;
      matrix = _times(
        a: <double>[contrast, 0, 0, 0, offset, 0, contrast, 0, 0, offset, 0, 0, contrast, 0, offset, 0, 0, 0, 1, 0],
        b: matrix,
      );
    }
    final saturation = this.saturation;
    if (saturation != null) matrix = _times(a: _saturate(saturation), b: matrix);
    final hue = hueRotateTurns;
    if (hue != null) matrix = _times(a: _hueRotate(hue * 2 * math.pi), b: matrix);
    final grayscale = this.grayscale;
    if (grayscale != null) matrix = _times(a: _saturate(1 - grayscale.clamp(0, 1)), b: matrix);
    final sepia = this.sepia;
    if (sepia != null) matrix = _times(a: _sepia(sepia.clamp(0, 1).toDouble()), b: matrix);
    final invert = this.invert;
    if (invert != null) {
      final factor = 1 - 2 * invert;
      final offset = invert * 255;
      matrix = _times(
        a: <double>[factor, 0, 0, 0, offset, 0, factor, 0, 0, offset, 0, 0, factor, 0, offset, 0, 0, 0, 1, 0],
        b: matrix,
      );
    }
    final opacity = this.opacity;
    if (opacity != null) {
      matrix = _times(a: <double>[1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, opacity, 0], b: matrix);
    }
    return matrix;
  }

  /// The filter Flutter draws this change with.
  ColorFilter toColorFilter() => ColorFilter.matrix(toMatrix());

  /// The change between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory ColorAdjust.lerp({required ColorAdjust a, required ColorAdjust b, required double t}) => ColorAdjust(
    brightness: _lerp(a: a.brightness, b: b.brightness, neutral: 1, t: t),
    contrast: _lerp(a: a.contrast, b: b.contrast, neutral: 1, t: t),
    saturation: _lerp(a: a.saturation, b: b.saturation, neutral: 1, t: t),
    hueRotateTurns: _lerp(a: a.hueRotateTurns, b: b.hueRotateTurns, neutral: 0, t: t),
    grayscale: _lerp(a: a.grayscale, b: b.grayscale, neutral: 0, t: t),
    sepia: _lerp(a: a.sepia, b: b.sepia, neutral: 0, t: t),
    invert: _lerp(a: a.invert, b: b.invert, neutral: 0, t: t),
    opacity: _lerp(a: a.opacity, b: b.opacity, neutral: 1, t: t),
  );

  static double? _lerp({required double? a, required double? b, required double neutral, required double t}) =>
      a == null && b == null ? null : (a ?? neutral) + ((b ?? neutral) - (a ?? neutral)) * t;

  static List<double> _scale(double factor) => <double>[
    factor,
    0,
    0,
    0,
    0,
    0,
    factor,
    0,
    0,
    0,
    0,
    0,
    factor,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];

  static List<double> _saturate(double s) => <double>[
    0.213 + 0.787 * s,
    0.715 - 0.715 * s,
    0.072 - 0.072 * s,
    0,
    0,
    0.213 - 0.213 * s,
    0.715 + 0.285 * s,
    0.072 - 0.072 * s,
    0,
    0,
    0.213 - 0.213 * s,
    0.715 - 0.715 * s,
    0.072 + 0.928 * s,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];

  static List<double> _hueRotate(double angle) {
    final cos = math.cos(angle);
    final sin = math.sin(angle);
    return <double>[
      0.213 + cos * 0.787 - sin * 0.213,
      0.715 - cos * 0.715 - sin * 0.715,
      0.072 - cos * 0.072 + sin * 0.928,
      0,
      0,
      0.213 - cos * 0.213 + sin * 0.143,
      0.715 + cos * 0.285 + sin * 0.140,
      0.072 - cos * 0.072 - sin * 0.283,
      0,
      0,
      0.213 - cos * 0.213 - sin * 0.787,
      0.715 - cos * 0.715 + sin * 0.715,
      0.072 + cos * 0.928 + sin * 0.072,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ];
  }

  static List<double> _sepia(double s) => <double>[
    0.393 + 0.607 * (1 - s),
    0.769 - 0.769 * (1 - s),
    0.189 - 0.189 * (1 - s),
    0,
    0,
    0.349 - 0.349 * (1 - s),
    0.686 + 0.314 * (1 - s),
    0.168 - 0.168 * (1 - s),
    0,
    0,
    0.272 - 0.272 * (1 - s),
    0.534 - 0.534 * (1 - s),
    0.131 + 0.869 * (1 - s),
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ];

  /// [a] applied after [b]: both 4 by 5, as rows of a 5 by 5 matrix whose
  /// last row is 0 0 0 0 1.
  static List<double> _times({required List<double> a, required List<double> b}) => <double>[
    for (var row = 0; row < 4; row++)
      for (var column = 0; column < 5; column++)
        a[row * 5] * b[column] +
            a[row * 5 + 1] * b[5 + column] +
            a[row * 5 + 2] * b[10 + column] +
            a[row * 5 + 3] * b[15 + column] +
            (column == 4 ? a[row * 5 + 4] : 0),
  ];

  /// These values with those given changed; a function given sets its value, to null too.
  ColorAdjust copyWith({
    double? Function()? brightness,
    double? Function()? contrast,
    double? Function()? saturation,
    double? Function()? hueRotateTurns,
    double? Function()? grayscale,
    double? Function()? sepia,
    double? Function()? invert,
    double? Function()? opacity,
  }) => ColorAdjust(
    brightness: brightness == null ? this.brightness : brightness(),
    contrast: contrast == null ? this.contrast : contrast(),
    saturation: saturation == null ? this.saturation : saturation(),
    hueRotateTurns: hueRotateTurns == null ? this.hueRotateTurns : hueRotateTurns(),
    grayscale: grayscale == null ? this.grayscale : grayscale(),
    sepia: sepia == null ? this.sepia : sepia(),
    invert: invert == null ? this.invert : invert(),
    opacity: opacity == null ? this.opacity : opacity(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  ColorAdjust merge(ColorAdjust? other) => other == null
      ? this
      : ColorAdjust(
          brightness: other.brightness ?? brightness,
          contrast: other.contrast ?? contrast,
          saturation: other.saturation ?? saturation,
          hueRotateTurns: other.hueRotateTurns ?? hueRotateTurns,
          grayscale: other.grayscale ?? grayscale,
          sepia: other.sepia ?? sepia,
          invert: other.invert ?? invert,
          opacity: other.opacity ?? opacity,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'brightness', value: brightness)
    ..value(name: 'contrast', value: contrast)
    ..value(name: 'saturation', value: saturation)
    ..value(name: 'hueRotateTurns', value: hueRotateTurns)
    ..value(name: 'grayscale', value: grayscale)
    ..value(name: 'sepia', value: sepia)
    ..value(name: 'invert', value: invert)
    ..value(name: 'opacity', value: opacity);
}
