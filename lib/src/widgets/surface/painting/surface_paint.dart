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
import 'package:fiber_app/src/values/design/shape/shape.dart';
import 'package:fiber_app/src/values/design/stroke/stroke_sides.dart';
import 'package:fiber_app/src/widgets/facets/box/focus_ring/focus_ring_facet.dart';
import 'package:fiber_app/src/widgets/surface/look/surface_look.dart';
import 'package:fiber_app/src/widgets/surface/painting/fill_painting.dart';
import 'package:fiber_app/src/widgets/surface/painting/surface_spot.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

/// What the painters of a surface draw, worked out by the surface on each frame.
@internal
final class SurfacePaint {
  /// The values of the states the surface is in.
  final SurfaceLook look;

  /// The ring drawn around the surface while it shows its focus.
  final FocusRingFacet? focusRing;

  /// The blend of the background with what lies under it.
  final BlendMode? backgroundBlendMode;

  /// Whether the background is painted in a layer of its own.
  final bool isBackgroundIsolated;

  /// How far inside the surface its background starts, for a background painted inside its border or its padding.
  final EdgeInsets backgroundInset;

  /// Whether the border is painted over the content rather than under it.
  final bool isBorderOverContent;

  /// How far outside the surface its border is drawn.
  final double borderOffset;

  /// More outlines drawn outside of the border, each outside the one before.
  final List<StrokeSides> rings;

  /// Whether no outer shadow shows under the surface.
  final bool isShadowKnockedOut;

  /// The light that sweeps over the surface while it loads, and where the sweep is, from 0 to 1, or null to show it
  /// still.
  final Shimmer? shimmer;

  /// Where the sweep of [shimmer] is, from 0 to 1.
  final double shimmerProgress;

  /// The spots of feedback, painted over the content.
  final List<SurfaceSpot> spots;

  /// The color of the highlight laid over the content.
  final Color? highlight;

  /// The direction the surface is laid out in.
  final TextDirection textDirection;

  /// The images the fills paint.
  final SurfaceImages images;

  /// What the painters draw.
  const SurfacePaint({
    required this.look,
    required this.textDirection,
    required this.images,
    this.focusRing,
    this.backgroundBlendMode,
    this.isBackgroundIsolated = false,
    this.backgroundInset = EdgeInsets.zero,
    this.isBorderOverContent = false,
    this.borderOffset = 0,
    this.rings = const <StrokeSides>[],
    this.isShadowKnockedOut = false,
    this.shimmer,
    this.shimmerProgress = 0,
    this.spots = const <SurfaceSpot>[],
    this.highlight,
  });

  /// The outline of the surface over [rect].
  Path outlineOf(Rect rect) => (look.shape ?? const RectangleShape()).pathOf(rect: rect, textDirection: textDirection);
}
