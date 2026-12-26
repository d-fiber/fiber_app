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

import 'package:fiber_app/src/values/design/color/gradient_space.dart';
import 'package:fiber_app/src/values/design/color/image_paint.dart';
import 'package:fiber_app/src/values/design/color/mesh_gradient.dart';
import 'package:fiber_app/src/values/design/color/pattern_kind.dart';
import 'package:fiber_app/src/values/design/color/shader_ref.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

part 'fills/blended_fill.dart';
part 'fills/color_fill.dart';
part 'fills/gradient_fill.dart';
part 'fills/image_fill.dart';
part 'fills/layered_fill.dart';
part 'fills/mesh_fill.dart';
part 'fills/no_fill.dart';
part 'fills/noise_fill.dart';
part 'fills/pattern_fill.dart';
part 'fills/shader_fill.dart';

/// What an area or a line is painted with: nothing, a color, a gradient, an
/// image, a mesh, a grain, a pattern, a shader, a blend, or several of them
/// stacked.
///
/// A background, a border side, a focus ring and the track of a switch all
/// take one, so that each can be a plain color or a gradient alike:
///
/// ```dart
/// Fill.color(Theme.colors.action.primary);
/// Fill.gradient(gradient: LinearGradient(colors: <Color>[from, to]), space: GradientSpace.oklch);
/// Fill.layers(<Fill>[Fill.image(ImagePaint(image: paper)), Fill.color(tint)]);
/// ```
///
/// The list of kinds is closed: a new kind would be a new major version.
sealed class Fill with Parity {
  /// A fill, for the kinds below.
  const Fill();

  /// Nothing: the area stays see-through.
  const factory Fill.none() = NoFill;

  /// One [color].
  const factory Fill.color(Color color) = ColorFill;

  /// A [gradient], linear, radial or sweep, blended in [space] and eased
  /// between its stops by [hints].
  const factory Fill.gradient({required Gradient gradient, GradientSpace? space, List<double>? hints}) = GradientFill;

  /// An [image].
  const factory Fill.image(ImagePaint image) = ImageFill;

  /// [layers] stacked, the first at the bottom.
  const factory Fill.layers(List<Fill> layers) = LayeredFill;

  /// A [mesh] of colored points blended into each other.
  const factory Fill.mesh(MeshGradient mesh) = MeshFill;

  /// A grain laid over [base], as on paper or frosted glass.
  const factory Fill.noise({double? opacity, double? scale, bool? isMonochrome, int? seed, Fill? base}) = NoiseFill;

  /// A motif of [kind] in [color], drawn again and again over [background].
  const factory Fill.pattern({
    required PatternKind kind,
    required Color color,
    Color? background,
    double? spacing,
    double? thickness,
    double? angleTurns,
  }) = PatternFill;

  /// A fragment shader of the app, painted where it can run, [fallback]
  /// elsewhere.
  const factory Fill.shader({required ShaderRef shader, required Fill fallback}) = ShaderFill;

  /// [fill] blended with what lies under it by [blendMode], at [opacity].
  const factory Fill.blended({required Fill fill, required BlendMode blendMode, double? opacity}) = BlendedFill;

  /// Whether it paints anything.
  bool get isVisible;

  /// The fill between [a] and [b] at [t], from 0, [a], to 1, [b].
  ///
  /// Two colors or two gradients blend; a color fades in from nothing and
  /// out to nothing; any other pair swaps half way.
  static Fill lerp(Fill a, Fill b, double t) {
    if (a == b) return a;
    return a.blendWith(other: b, t: t);
  }

  /// This fill and [other] blended at [t], from 0, this fill, to 1, [other]:
  /// two colors or two gradients blend, a color fades in from nothing and
  /// out to nothing, and any other pair swaps half way.
  ///
  /// [lerp] calls it, so a theme change animates the fill of a style:
  ///
  /// ```dart
  /// const Fill.color(Color(0xFF000000)).blendWith(other: const Fill.color(Color(0xFFFFFFFF)), t: 0.5);
  /// ```
  Fill blendWith({required Fill other, required double t}) => t < 0.5 ? this : other;
}
