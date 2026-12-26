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

import 'package:fiber_app/src/values/design/color/shader_ref.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/color_adjust.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

part 'content_filters/blur_filter.dart';
part 'content_filters/color_adjust_filter.dart';
part 'content_filters/composed_filter.dart';
part 'content_filters/dilate_filter.dart';
part 'content_filters/drop_shadow_filter.dart';
part 'content_filters/erode_filter.dart';
part 'content_filters/matrix_filter.dart';
part 'content_filters/shader_filter.dart';

/// A filter laid over what a widget draws or over what lies behind it: a
/// blur, a dilation, an erosion, a matrix, a change of colors, a shader, a
/// shadow of the content, or two of them in a row.
///
/// Unlike the filters of Flutter, it is constant and can be compared, so
/// that a style holds it and a change of style is seen:
///
/// ```dart
/// EffectsFacet(imageFilter: States<ContentFilter>.all(ContentFilter.blur(sigmaX: 4, sigmaY: 4)));
/// ```
sealed class ContentFilter with Parity {
  /// A filter, for the kinds below.
  const ContentFilter();

  /// A blur of [sigmaX] across and [sigmaY] down, in logical pixels.
  const factory ContentFilter.blur({required double sigmaX, required double sigmaY, TileMode? tileMode}) = BlurFilter;

  /// Every shape grown by [radiusX] across and [radiusY] down.
  const factory ContentFilter.dilate({required double radiusX, required double radiusY}) = DilateFilter;

  /// Every shape shrunk by [radiusX] across and [radiusY] down.
  const factory ContentFilter.erode({required double radiusX, required double radiusY}) = ErodeFilter;

  /// The 4 by 4 [matrix4], sixteen values in column order, applied to what
  /// is drawn.
  const factory ContentFilter.matrix({required List<double> matrix4, FilterQuality? filterQuality}) = MatrixFilter;

  /// [inner] first, then [outer] over its result.
  const factory ContentFilter.compose({required ContentFilter outer, required ContentFilter inner}) = ComposedFilter;

  /// The colors changed by [adjust]: brightness, contrast, saturation and
  /// the others.
  const factory ContentFilter.color(ColorAdjust adjust) = ColorAdjustFilter;

  /// A fragment shader of the app, run where it can, [fallback] elsewhere.
  const factory ContentFilter.shader({required ShaderRef shader, required ContentFilter fallback}) = ShaderFilter;

  /// A shadow of the content itself, of its silhouette rather than its box,
  /// as under an icon or a cut-out picture.
  const factory ContentFilter.dropShadow({required Color color, Offset? offset, double? blurSigma}) = DropShadowFilter;

  /// The filter Flutter draws with.
  ui.ImageFilter toImageFilter();
}
