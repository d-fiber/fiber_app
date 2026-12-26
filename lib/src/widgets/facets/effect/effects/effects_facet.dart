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

import 'package:fiber_app/src/values/design/color/shimmer.dart';
import 'package:fiber_app/src/values/design/shadow/shadow_layers.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/backdrop.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/color_adjust.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/content_filter.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/mask.dart';
import 'package:fiber_app/src/widgets/facets/effect/effects/transformation.dart';
import 'package:fiber_app/src/widgets/style/context/conditions/states.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// The effects drawn over a widget, per state: its opacity, a change of size or turn, filters, a mask, the
/// frosted glass behind it, how it cuts its content and a shimmer.
///
/// ```dart
/// EffectsFacet(
///   opacity: States<double>(normal: 1, disabled: Theme.opacities.disabled),
///   transform: States<Transformation>(normal: Transformation(), pressed: Transformation(scale: 0.97)),
/// );
/// ```
final class EffectsFacet with Parity {
  /// The opacity of the whole widget, per state, from 0, invisible, to 1, opaque.
  final States<double>? opacity;

  /// A change of size, turn or place, per state, that leaves the layout as it is.
  final States<Transformation>? transform;

  /// A filter laid over the content, such as a blur, per state.
  final States<ContentFilter>? imageFilter;

  /// A change of the colors of the content, such as grey, per state.
  final States<ColorAdjust>? colorAdjust;

  /// The frosted glass behind the widget, per state.
  final States<Backdrop>? backdrop;

  /// How the outline cuts the content.
  final Clip? clip;

  /// The light that sweeps over a placeholder while the content loads.
  final Shimmer? shimmer;

  /// A mask that hides part of the widget, such as an edge that fades, per state.
  final States<Mask>? mask;

  /// How the whole widget blends with what lies behind it.
  final BlendMode? blendMode;

  /// The shadows of the shape of the content, rather than of the box, such as under a cut-out picture.
  final States<ShadowLayers>? contentShadow;

  /// Whether the widget hides once turned to show its back, as a card that flips.
  final bool? isBackfaceHidden;

  /// Each value left unset unless given.
  const EffectsFacet({
    this.opacity,
    this.transform,
    this.imageFilter,
    this.colorAdjust,
    this.backdrop,
    this.clip,
    this.shimmer,
    this.mask,
    this.blendMode,
    this.contentShadow,
    this.isBackfaceHidden,
  });

  /// These values with those given changed; a function given sets its value, to null too.
  EffectsFacet copyWith({
    States<double>? Function()? opacity,
    States<Transformation>? Function()? transform,
    States<ContentFilter>? Function()? imageFilter,
    States<ColorAdjust>? Function()? colorAdjust,
    States<Backdrop>? Function()? backdrop,
    Clip? Function()? clip,
    Shimmer? Function()? shimmer,
    States<Mask>? Function()? mask,
    BlendMode? Function()? blendMode,
    States<ShadowLayers>? Function()? contentShadow,
    bool? Function()? isBackfaceHidden,
  }) => EffectsFacet(
    opacity: opacity == null ? this.opacity : opacity(),
    transform: transform == null ? this.transform : transform(),
    imageFilter: imageFilter == null ? this.imageFilter : imageFilter(),
    colorAdjust: colorAdjust == null ? this.colorAdjust : colorAdjust(),
    backdrop: backdrop == null ? this.backdrop : backdrop(),
    clip: clip == null ? this.clip : clip(),
    shimmer: shimmer == null ? this.shimmer : shimmer(),
    mask: mask == null ? this.mask : mask(),
    blendMode: blendMode == null ? this.blendMode : blendMode(),
    contentShadow: contentShadow == null ? this.contentShadow : contentShadow(),
    isBackfaceHidden: isBackfaceHidden == null ? this.isBackfaceHidden : isBackfaceHidden(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  EffectsFacet merge(EffectsFacet? other) => other == null
      ? this
      : EffectsFacet(
          opacity: other.opacity ?? opacity,
          transform: other.transform ?? transform,
          imageFilter: other.imageFilter ?? imageFilter,
          colorAdjust: other.colorAdjust ?? colorAdjust,
          backdrop: other.backdrop ?? backdrop,
          clip: other.clip ?? clip,
          shimmer: other.shimmer ?? shimmer,
          mask: other.mask ?? mask,
          blendMode: other.blendMode ?? blendMode,
          contentShadow: other.contentShadow ?? contentShadow,
          isBackfaceHidden: other.isBackfaceHidden ?? isBackfaceHidden,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'opacity', value: opacity)
    ..value(name: 'transform', value: transform)
    ..value(name: 'imageFilter', value: imageFilter)
    ..value(name: 'colorAdjust', value: colorAdjust)
    ..value(name: 'backdrop', value: backdrop)
    ..value(name: 'clip', value: clip)
    ..value(name: 'shimmer', value: shimmer)
    ..value(name: 'mask', value: mask)
    ..value(name: 'blendMode', value: blendMode)
    ..value(name: 'contentShadow', value: contentShadow)
    ..value(name: 'isBackfaceHidden', value: isBackfaceHidden);
}
