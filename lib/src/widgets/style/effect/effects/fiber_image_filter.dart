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

import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:fiber_app/src/widgets/style/effect/effects/fiber_color_adjust.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_shader_ref.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// A filter laid over what a widget draws or over what lies behind it: a
/// blur, a dilation, an erosion, a matrix, a change of colors, a shader, a
/// shadow of the content, or two of them in a row.
///
/// Unlike the filters of Flutter, it is constant and can be compared, so
/// that a style holds it and a change of style is seen:
///
/// ```dart
/// FiberEffectsFacet(imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 4, sigmaY: 4)));
/// ```
sealed class FiberImageFilter with Parity {
  /// A filter, for the kinds below.
  const FiberImageFilter();

  /// A blur of [sigmaX] across and [sigmaY] down, in logical pixels.
  const factory FiberImageFilter.blur({required double sigmaX, required double sigmaY, TileMode? tileMode}) =
      FiberBlurFilter;

  /// Every shape grown by [radiusX] across and [radiusY] down.
  const factory FiberImageFilter.dilate({required double radiusX, required double radiusY}) = FiberDilateFilter;

  /// Every shape shrunk by [radiusX] across and [radiusY] down.
  const factory FiberImageFilter.erode({required double radiusX, required double radiusY}) = FiberErodeFilter;

  /// The 4 by 4 [matrix4], sixteen values in column order, applied to what
  /// is drawn.
  const factory FiberImageFilter.matrix({required List<double> matrix4, FilterQuality? filterQuality}) =
      FiberMatrixFilter;

  /// [inner] first, then [outer] over its result.
  const factory FiberImageFilter.compose({required FiberImageFilter outer, required FiberImageFilter inner}) =
      FiberComposedFilter;

  /// The colors changed by [adjust]: brightness, contrast, saturation and
  /// the others.
  const factory FiberImageFilter.color(FiberColorAdjust adjust) = FiberColorAdjustFilter;

  /// A fragment shader of the app, run where it can, [fallback] elsewhere.
  const factory FiberImageFilter.shader(FiberShaderRef shader, {required FiberImageFilter fallback}) =
      FiberShaderFilter;

  /// A shadow of the content itself, of its silhouette rather than its box,
  /// as under an icon or a cut-out picture.
  const factory FiberImageFilter.dropShadow({required Color color, Offset? offset, double? blurSigma}) =
      FiberDropShadowFilter;

  /// The filter Flutter draws with.
  ui.ImageFilter toImageFilter();
}

/// A blur.
final class FiberBlurFilter extends FiberImageFilter {
  /// The blur across, in logical pixels.
  final double sigmaX;

  /// The blur down, in logical pixels.
  final double sigmaY;

  /// How the edges are filled, the edges stretched when null.
  final TileMode? tileMode;

  /// A blur of [sigmaX] across and [sigmaY] down.
  const FiberBlurFilter({required this.sigmaX, required this.sigmaY, this.tileMode});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY, tileMode: tileMode);

  /// This filter with the values given changed.
  FiberBlurFilter copyWith({double? sigmaX, double? sigmaY, TileMode? Function()? tileMode}) => FiberBlurFilter(
    sigmaX: sigmaX ?? this.sigmaX,
    sigmaY: sigmaY ?? this.sigmaY,
    tileMode: tileMode == null ? this.tileMode : tileMode(),
  );

  @override
  void props(ParityProps props) => props
    ..value('sigmaX', sigmaX)
    ..value('sigmaY', sigmaY)
    ..value('tileMode', tileMode);
}

/// A dilation, which grows every shape.
final class FiberDilateFilter extends FiberImageFilter {
  /// How much a shape grows across, in logical pixels.
  final double radiusX;

  /// How much a shape grows down, in logical pixels.
  final double radiusY;

  /// A dilation of [radiusX] across and [radiusY] down.
  const FiberDilateFilter({required this.radiusX, required this.radiusY});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.dilate(radiusX: radiusX, radiusY: radiusY);

  /// This filter with the values given changed.
  FiberDilateFilter copyWith({double? radiusX, double? radiusY}) =>
      FiberDilateFilter(radiusX: radiusX ?? this.radiusX, radiusY: radiusY ?? this.radiusY);

  @override
  void props(ParityProps props) => props
    ..value('radiusX', radiusX)
    ..value('radiusY', radiusY);
}

/// An erosion, which shrinks every shape.
final class FiberErodeFilter extends FiberImageFilter {
  /// How much a shape shrinks across, in logical pixels.
  final double radiusX;

  /// How much a shape shrinks down, in logical pixels.
  final double radiusY;

  /// An erosion of [radiusX] across and [radiusY] down.
  const FiberErodeFilter({required this.radiusX, required this.radiusY});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.erode(radiusX: radiusX, radiusY: radiusY);

  /// This filter with the values given changed.
  FiberErodeFilter copyWith({double? radiusX, double? radiusY}) =>
      FiberErodeFilter(radiusX: radiusX ?? this.radiusX, radiusY: radiusY ?? this.radiusY);

  @override
  void props(ParityProps props) => props
    ..value('radiusX', radiusX)
    ..value('radiusY', radiusY);
}

/// A matrix applied to what is drawn.
final class FiberMatrixFilter extends FiberImageFilter {
  /// The sixteen values of the 4 by 4 matrix, in column order.
  final List<double> matrix4;

  /// How finely the result is sampled, low when null.
  final FilterQuality? filterQuality;

  /// The matrix [matrix4].
  const FiberMatrixFilter({required this.matrix4, this.filterQuality});

  @override
  ui.ImageFilter toImageFilter() =>
      ui.ImageFilter.matrix(Float64List.fromList(matrix4), filterQuality: filterQuality ?? FilterQuality.low);

  /// This filter with the values given changed.
  FiberMatrixFilter copyWith({List<double>? matrix4, FilterQuality? Function()? filterQuality}) => FiberMatrixFilter(
    matrix4: matrix4 ?? this.matrix4,
    filterQuality: filterQuality == null ? this.filterQuality : filterQuality(),
  );

  @override
  void props(ParityProps props) => props
    ..value('matrix4', matrix4)
    ..value('filterQuality', filterQuality);
}

/// Two filters in a row.
final class FiberComposedFilter extends FiberImageFilter {
  /// The filter applied second.
  final FiberImageFilter outer;

  /// The filter applied first.
  final FiberImageFilter inner;

  /// [inner], then [outer].
  const FiberComposedFilter({required this.outer, required this.inner});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.compose(outer: outer.toImageFilter(), inner: inner.toImageFilter());

  /// This filter with the values given changed.
  FiberComposedFilter copyWith({FiberImageFilter? outer, FiberImageFilter? inner}) =>
      FiberComposedFilter(outer: outer ?? this.outer, inner: inner ?? this.inner);

  @override
  void props(ParityProps props) => props
    ..value('outer', outer)
    ..value('inner', inner);
}

/// A change of the colors of what is drawn.
final class FiberColorAdjustFilter extends FiberImageFilter {
  /// The change of the colors.
  final FiberColorAdjust adjust;

  /// The colors changed by [adjust].
  const FiberColorAdjustFilter(this.adjust);

  @override
  ui.ImageFilter toImageFilter() => adjust.toColorFilter();

  @override
  void props(ParityProps props) => props.value('adjust', adjust);
}

/// A filter run by a fragment shader of the app.
///
/// Until Fiber runs the shader, the filter is [fallback]; it is too where
/// shaders cannot run.
final class FiberShaderFilter extends FiberImageFilter {
  /// The shader and its values.
  final FiberShaderRef shader;

  /// The filter used where the shader does not run.
  final FiberImageFilter fallback;

  /// The filter of [shader], [fallback] elsewhere.
  const FiberShaderFilter(this.shader, {required this.fallback});

  @override
  ui.ImageFilter toImageFilter() => fallback.toImageFilter();

  /// This filter with the values given changed.
  FiberShaderFilter copyWith({FiberShaderRef? shader, FiberImageFilter? fallback}) =>
      FiberShaderFilter(shader ?? this.shader, fallback: fallback ?? this.fallback);

  @override
  void props(ParityProps props) => props
    ..value('shader', shader)
    ..value('fallback', fallback);
}

/// A shadow of the silhouette of what is drawn.
///
/// Until Fiber draws it, the filter leaves the content as it is, with no
/// shadow.
final class FiberDropShadowFilter extends FiberImageFilter {
  /// The color of the shadow.
  final Color color;

  /// How far the shadow falls, in logical pixels; right under the content
  /// when null.
  final Offset? offset;

  /// How soft the shadow is, in logical pixels; sharp when null.
  final double? blurSigma;

  /// A shadow of [color].
  const FiberDropShadowFilter({required this.color, this.offset, this.blurSigma});

  @override
  ui.ImageFilter toImageFilter() => ui.ImageFilter.matrix(Matrix4.identity().storage);

  /// This filter with the values given changed; a function given sets its
  /// value, to null too.
  FiberDropShadowFilter copyWith({Color? color, Offset? Function()? offset, double? Function()? blurSigma}) =>
      FiberDropShadowFilter(
        color: color ?? this.color,
        offset: offset == null ? this.offset : offset(),
        blurSigma: blurSigma == null ? this.blurSigma : blurSigma(),
      );

  @override
  void props(ParityProps props) => props
    ..value('color', color)
    ..value('offset', offset)
    ..value('blurSigma', blurSigma);
}
