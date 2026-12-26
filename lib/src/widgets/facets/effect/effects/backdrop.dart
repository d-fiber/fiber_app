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

import 'package:fiber_app/src/values/design/color/fill.dart';
import 'package:fiber_parity/fiber_parity.dart';

/// The frosted glass behind a widget: what lies under it, blurred, tinted and saturated, up to the Liquid Glass of
/// Apple systems.
///
/// ```dart
/// Backdrop(blurSigma: 20, tint: Fill.color(Theme.colors.glass.tint), saturation: 1.8);
/// ```
///
/// Refraction, edge highlight, dispersion, depth and the press that swells the glass need shaders. Until Fiber draws
/// them, and where shaders cannot run, the glass is blurred and tinted only.
final class Backdrop with Parity {
  /// How blurred what lies behind is, in logical pixels.
  final double? blurSigma;

  /// The fill laid over the blur.
  final Fill? tint;

  /// How vivid the colors behind turn, as a factor: 1 keeps them.
  final double? saturation;

  /// How bright what lies behind turns, as a factor: 1 keeps it.
  final double? brightness;

  /// How much the lightness of what lies behind shows through the tint, from 0 to 1.
  final double? luminosity;

  /// How strong the grain on the glass is, from 0, none, to 1.
  final double? noiseOpacity;

  /// How the blur blends with what lies behind.
  final BlendMode? blendMode;

  /// Whether the glass is drawn: false keeps the tint alone. True when null.
  final bool? isEnabled;

  /// How much the glass bends what lies behind near its edges, from 0 to 1.
  final double? refraction;

  /// How bright the light caught by the edge of the glass is, from 0 to 1.
  final double? edgeHighlight;

  /// Where the light comes from, in turns clockwise from the top.
  final double? edgeHighlightAngleTurns;

  /// How much the colors split at the edges of the glass, as through a prism, from 0 to 1.
  final double? dispersion;

  /// How thick the glass looks, in logical pixels.
  final double? depth;

  /// Whether the glass swells and shines under a press.
  final bool? isInteractive;

  /// The group of glass widgets whose shapes melt together when they come close.
  final String? groupId;

  /// How close two glass widgets of a group come before they melt together, in logical pixels.
  final double? mergeDistance;

  /// The opaque fill shown in place of the glass when the system asks for less transparency.
  final Fill? reducedTransparencyFill;

  /// Each value left unset unless given.
  const Backdrop({
    this.blurSigma,
    this.tint,
    this.saturation,
    this.brightness,
    this.luminosity,
    this.noiseOpacity,
    this.blendMode,
    this.isEnabled,
    this.refraction,
    this.edgeHighlight,
    this.edgeHighlightAngleTurns,
    this.dispersion,
    this.depth,
    this.isInteractive,
    this.groupId,
    this.mergeDistance,
    this.reducedTransparencyFill,
  });

  /// The glass between [a] and [b] at [t], from 0, [a], to 1, [b].
  factory Backdrop.lerp({required Backdrop a, required Backdrop b, required double t}) {
    final isFirstHalf = t < 0.5;
    final fromTint = a.tint;
    final toTint = b.tint;
    return Backdrop(
      blurSigma: lerpDouble(a.blurSigma, b.blurSigma, t),
      tint: fromTint == null || toTint == null ? (isFirstHalf ? fromTint : toTint) : Fill.lerp(fromTint, toTint, t),
      saturation: lerpDouble(a.saturation, b.saturation, t),
      brightness: lerpDouble(a.brightness, b.brightness, t),
      luminosity: lerpDouble(a.luminosity, b.luminosity, t),
      noiseOpacity: lerpDouble(a.noiseOpacity, b.noiseOpacity, t),
      blendMode: isFirstHalf ? a.blendMode : b.blendMode,
      isEnabled: isFirstHalf ? a.isEnabled : b.isEnabled,
      refraction: lerpDouble(a.refraction, b.refraction, t),
      edgeHighlight: lerpDouble(a.edgeHighlight, b.edgeHighlight, t),
      edgeHighlightAngleTurns: lerpDouble(a.edgeHighlightAngleTurns, b.edgeHighlightAngleTurns, t),
      dispersion: lerpDouble(a.dispersion, b.dispersion, t),
      depth: lerpDouble(a.depth, b.depth, t),
      isInteractive: isFirstHalf ? a.isInteractive : b.isInteractive,
      groupId: isFirstHalf ? a.groupId : b.groupId,
      mergeDistance: lerpDouble(a.mergeDistance, b.mergeDistance, t),
      reducedTransparencyFill: isFirstHalf ? a.reducedTransparencyFill : b.reducedTransparencyFill,
    );
  }

  /// These values with those given changed; a function given sets its value, to null too.
  Backdrop copyWith({
    double? Function()? blurSigma,
    Fill? Function()? tint,
    double? Function()? saturation,
    double? Function()? brightness,
    double? Function()? luminosity,
    double? Function()? noiseOpacity,
    BlendMode? Function()? blendMode,
    bool? Function()? isEnabled,
    double? Function()? refraction,
    double? Function()? edgeHighlight,
    double? Function()? edgeHighlightAngleTurns,
    double? Function()? dispersion,
    double? Function()? depth,
    bool? Function()? isInteractive,
    String? Function()? groupId,
    double? Function()? mergeDistance,
    Fill? Function()? reducedTransparencyFill,
  }) => Backdrop(
    blurSigma: blurSigma == null ? this.blurSigma : blurSigma(),
    tint: tint == null ? this.tint : tint(),
    saturation: saturation == null ? this.saturation : saturation(),
    brightness: brightness == null ? this.brightness : brightness(),
    luminosity: luminosity == null ? this.luminosity : luminosity(),
    noiseOpacity: noiseOpacity == null ? this.noiseOpacity : noiseOpacity(),
    blendMode: blendMode == null ? this.blendMode : blendMode(),
    isEnabled: isEnabled == null ? this.isEnabled : isEnabled(),
    refraction: refraction == null ? this.refraction : refraction(),
    edgeHighlight: edgeHighlight == null ? this.edgeHighlight : edgeHighlight(),
    edgeHighlightAngleTurns: edgeHighlightAngleTurns == null ? this.edgeHighlightAngleTurns : edgeHighlightAngleTurns(),
    dispersion: dispersion == null ? this.dispersion : dispersion(),
    depth: depth == null ? this.depth : depth(),
    isInteractive: isInteractive == null ? this.isInteractive : isInteractive(),
    groupId: groupId == null ? this.groupId : groupId(),
    mergeDistance: mergeDistance == null ? this.mergeDistance : mergeDistance(),
    reducedTransparencyFill: reducedTransparencyFill == null ? this.reducedTransparencyFill : reducedTransparencyFill(),
  );

  /// These values, with each value [other] sets taking the place of the one here.
  Backdrop merge(Backdrop? other) => other == null
      ? this
      : Backdrop(
          blurSigma: other.blurSigma ?? blurSigma,
          tint: other.tint ?? tint,
          saturation: other.saturation ?? saturation,
          brightness: other.brightness ?? brightness,
          luminosity: other.luminosity ?? luminosity,
          noiseOpacity: other.noiseOpacity ?? noiseOpacity,
          blendMode: other.blendMode ?? blendMode,
          isEnabled: other.isEnabled ?? isEnabled,
          refraction: other.refraction ?? refraction,
          edgeHighlight: other.edgeHighlight ?? edgeHighlight,
          edgeHighlightAngleTurns: other.edgeHighlightAngleTurns ?? edgeHighlightAngleTurns,
          dispersion: other.dispersion ?? dispersion,
          depth: other.depth ?? depth,
          isInteractive: other.isInteractive ?? isInteractive,
          groupId: other.groupId ?? groupId,
          mergeDistance: other.mergeDistance ?? mergeDistance,
          reducedTransparencyFill: other.reducedTransparencyFill ?? reducedTransparencyFill,
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'blurSigma', value: blurSigma)
    ..value(name: 'tint', value: tint)
    ..value(name: 'saturation', value: saturation)
    ..value(name: 'brightness', value: brightness)
    ..value(name: 'luminosity', value: luminosity)
    ..value(name: 'noiseOpacity', value: noiseOpacity)
    ..value(name: 'blendMode', value: blendMode)
    ..value(name: 'isEnabled', value: isEnabled)
    ..value(name: 'refraction', value: refraction)
    ..value(name: 'edgeHighlight', value: edgeHighlight)
    ..value(name: 'edgeHighlightAngleTurns', value: edgeHighlightAngleTurns)
    ..value(name: 'dispersion', value: dispersion)
    ..value(name: 'depth', value: depth)
    ..value(name: 'isInteractive', value: isInteractive)
    ..value(name: 'groupId', value: groupId)
    ..value(name: 'mergeDistance', value: mergeDistance)
    ..value(name: 'reducedTransparencyFill', value: reducedTransparencyFill);
}
