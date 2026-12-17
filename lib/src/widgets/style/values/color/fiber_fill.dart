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

import 'package:fiber_app/src/widgets/style/values/color/fiber_gradient_space.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_image_paint.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_mesh_gradient.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_pattern_kind.dart';
import 'package:fiber_app/src/widgets/style/values/color/fiber_shader_ref.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/widgets.dart';

/// What an area or a line is painted with: nothing, a color, a gradient, an
/// image, a mesh, a grain, a pattern, a shader, a blend, or several of them
/// stacked.
///
/// A background, a border side, a focus ring and the track of a switch all
/// take one, so that each can be a plain color or a gradient alike:
///
/// ```dart
/// FiberFill.color(Theme.colors.action.primary);
/// FiberFill.gradient(LinearGradient(colors: <Color>[from, to]), space: FiberGradientSpace.oklch);
/// FiberFill.layers(<FiberFill>[FiberFill.image(FiberImagePaint(image: paper)), FiberFill.color(tint)]);
/// ```
///
/// The list of kinds is closed: a new kind would be a new major version.
sealed class FiberFill with Parity {
  /// A fill, for the kinds below.
  const FiberFill();

  /// Nothing: the area stays see-through.
  const factory FiberFill.none() = FiberNoFill;

  /// One [color].
  const factory FiberFill.color(Color color) = FiberColorFill;

  /// A [gradient], linear, radial or sweep, blended in [space] and eased
  /// between its stops by [hints].
  const factory FiberFill.gradient(Gradient gradient, {FiberGradientSpace? space, List<double>? hints}) =
      FiberGradientFill;

  /// An [image].
  const factory FiberFill.image(FiberImagePaint image) = FiberImageFill;

  /// [layers] stacked, the first at the bottom.
  const factory FiberFill.layers(List<FiberFill> layers) = FiberLayeredFill;

  /// A [mesh] of colored points blended into each other.
  const factory FiberFill.mesh(FiberMeshGradient mesh) = FiberMeshFill;

  /// A grain laid over [base], as on paper or frosted glass.
  const factory FiberFill.noise({double? opacity, double? scale, bool? isMonochrome, int? seed, FiberFill? base}) =
      FiberNoiseFill;

  /// A motif of [kind] in [color], drawn again and again over [background].
  const factory FiberFill.pattern({
    required FiberPatternKind kind,
    required Color color,
    Color? background,
    double? spacing,
    double? thickness,
    double? angleTurns,
  }) = FiberPatternFill;

  /// A fragment shader of the app, painted where it can run, [fallback]
  /// elsewhere.
  const factory FiberFill.shader(FiberShaderRef shader, {required FiberFill fallback}) = FiberShaderFill;

  /// [fill] blended with what lies under it by [blendMode], at [opacity].
  const factory FiberFill.blended({required FiberFill fill, required BlendMode blendMode, double? opacity}) =
      FiberBlendedFill;

  /// Whether it paints anything.
  bool get isVisible;

  /// The fill between [a] and [b] at [t], from 0, [a], to 1, [b].
  ///
  /// Two colors or two gradients blend; a color fades in from nothing and
  /// out to nothing; any other pair swaps half way.
  static FiberFill lerp(FiberFill a, FiberFill b, double t) {
    if (a == b) return a;
    if (a is FiberColorFill && b is FiberColorFill) return FiberColorFill(Color.lerp(a.color, b.color, t) ?? b.color);
    if (a is FiberNoFill && b is FiberColorFill) return FiberColorFill(b.color.withValues(alpha: b.color.a * t));
    if (a is FiberColorFill && b is FiberNoFill) return FiberColorFill(a.color.withValues(alpha: a.color.a * (1 - t)));
    if (a is FiberGradientFill && b is FiberGradientFill) {
      return FiberGradientFill(
        Gradient.lerp(a.gradient, b.gradient, t) ?? b.gradient,
        space: t < 0.5 ? a.space : b.space,
        hints: t < 0.5 ? a.hints : b.hints,
      );
    }
    return t < 0.5 ? a : b;
  }
}

/// A fill that paints nothing.
final class FiberNoFill extends FiberFill {
  /// Nothing.
  const FiberNoFill();

  @override
  bool get isVisible => false;

  @override
  void props(ParityProps props) {}
}

/// A fill of one color.
final class FiberColorFill extends FiberFill {
  /// The color.
  final Color color;

  /// A fill of [color].
  const FiberColorFill(this.color);

  @override
  bool get isVisible => color.a > 0;

  @override
  void props(ParityProps props) => props.value('color', color);
}

/// A fill of a gradient, blended in the color space asked.
final class FiberGradientFill extends FiberFill {
  static const int _stepsPerSegment = 8;

  /// The gradient: a `LinearGradient`, a `RadialGradient` or a
  /// `SweepGradient`.
  final Gradient gradient;

  /// The color space the colors blend in, sRGB as Flutter does when null.
  final FiberGradientSpace? space;

  /// Where the middle of each blend falls between two stops, one value per
  /// pair of stops, from 0 to 1: 0.5 is the plain middle, 0.2 brings it
  /// near the first stop.
  final List<double>? hints;

  /// A fill of [gradient].
  const FiberGradientFill(this.gradient, {this.space, this.hints});

  @override
  bool get isVisible => gradient.colors.any((color) => color.a > 0);

  /// The gradient Flutter paints: [gradient] itself in sRGB with no hints,
  /// or the same gradient with stops added in between, computed in [space]
  /// and eased by [hints].
  Gradient get resolvedGradient {
    final space = this.space ?? FiberGradientSpace.srgb;
    final hints = this.hints;
    final colors = gradient.colors;
    if ((space == FiberGradientSpace.srgb && hints == null) || colors.length < 2) return gradient;
    final stops = gradient.stops ?? <double>[for (var i = 0; i < colors.length; i++) i / (colors.length - 1)];
    final resolvedColors = <Color>[colors.first];
    final resolvedStops = <double>[stops.first];
    for (var segment = 0; segment < colors.length - 1; segment++) {
      final hint = hints != null && segment < hints.length ? hints[segment] : 0.5;
      for (var step = 1; step <= _stepsPerSegment; step++) {
        final progress = step / _stepsPerSegment;
        resolvedColors.add(_blend(colors[segment], colors[segment + 1], _hinted(progress, hint), space));
        resolvedStops.add(stops[segment] + (stops[segment + 1] - stops[segment]) * progress);
      }
    }
    return switch (gradient) {
      final LinearGradient linear => LinearGradient(
        begin: linear.begin,
        end: linear.end,
        colors: resolvedColors,
        stops: resolvedStops,
        tileMode: linear.tileMode,
        transform: linear.transform,
      ),
      final RadialGradient radial => RadialGradient(
        center: radial.center,
        radius: radial.radius,
        colors: resolvedColors,
        stops: resolvedStops,
        tileMode: radial.tileMode,
        focal: radial.focal,
        focalRadius: radial.focalRadius,
        transform: radial.transform,
      ),
      final SweepGradient sweep => SweepGradient(
        center: sweep.center,
        startAngle: sweep.startAngle,
        endAngle: sweep.endAngle,
        colors: resolvedColors,
        stops: resolvedStops,
        tileMode: sweep.tileMode,
        transform: sweep.transform,
      ),
      _ => gradient,
    };
  }

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  FiberGradientFill copyWith({
    Gradient? gradient,
    FiberGradientSpace? Function()? space,
    List<double>? Function()? hints,
  }) => FiberGradientFill(
    gradient ?? this.gradient,
    space: space == null ? this.space : space(),
    hints: hints == null ? this.hints : hints(),
  );

  @override
  void props(ParityProps props) => props
    ..value('gradient', gradient)
    ..value('space', space)
    ..value('hints', hints);

  static double _hinted(double progress, double hint) {
    if (hint <= 0) return 1;
    if (hint >= 1) return 0;
    if (hint == 0.5) return progress;
    return math.pow(progress, math.log(0.5) / math.log(hint)).toDouble();
  }

  static Color _blend(Color a, Color b, double t, FiberGradientSpace space) {
    final alpha = a.a + (b.a - a.a) * t;
    switch (space) {
      case FiberGradientSpace.srgb:
        return Color.lerp(a, b, t) ?? b;
      case FiberGradientSpace.linear:
        return _fromLinear(
          alpha,
          _toLinear(a.r) + (_toLinear(b.r) - _toLinear(a.r)) * t,
          _toLinear(a.g) + (_toLinear(b.g) - _toLinear(a.g)) * t,
          _toLinear(a.b) + (_toLinear(b.b) - _toLinear(a.b)) * t,
        );
      case FiberGradientSpace.oklab:
        final from = _oklab(a);
        final to = _oklab(b);
        return _fromOklab(
          alpha,
          from[0] + (to[0] - from[0]) * t,
          from[1] + (to[1] - from[1]) * t,
          from[2] + (to[2] - from[2]) * t,
        );
      case FiberGradientSpace.oklch:
      case FiberGradientSpace.oklchLonger:
        final from = _oklab(a);
        final to = _oklab(b);
        final fromChroma = math.sqrt(from[1] * from[1] + from[2] * from[2]);
        final toChroma = math.sqrt(to[1] * to[1] + to[2] * to[2]);
        var fromHue = math.atan2(from[2], from[1]);
        var toHue = math.atan2(to[2], to[1]);
        var delta = toHue - fromHue;
        if (delta > math.pi) delta -= 2 * math.pi;
        if (delta < -math.pi) delta += 2 * math.pi;
        if (space == FiberGradientSpace.oklchLonger && delta != 0) delta -= delta.sign * 2 * math.pi;
        if (fromChroma < 1e-4) fromHue = toHue;
        if (toChroma < 1e-4) toHue = fromHue;
        final hue = fromChroma < 1e-4 || toChroma < 1e-4 ? fromHue : fromHue + delta * t;
        final chroma = fromChroma + (toChroma - fromChroma) * t;
        return _fromOklab(alpha, from[0] + (to[0] - from[0]) * t, chroma * math.cos(hue), chroma * math.sin(hue));
    }
  }

  static double _toLinear(double channel) =>
      channel <= 0.04045 ? channel / 12.92 : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();

  static double _toGamma(double channel) {
    final clamped = channel.clamp(0.0, 1.0);
    return clamped <= 0.0031308 ? clamped * 12.92 : 1.055 * math.pow(clamped, 1 / 2.4) - 0.055;
  }

  static Color _fromLinear(double alpha, double red, double green, double blue) =>
      Color.from(alpha: alpha, red: _toGamma(red), green: _toGamma(green), blue: _toGamma(blue));

  static List<double> _oklab(Color color) {
    final red = _toLinear(color.r);
    final green = _toLinear(color.g);
    final blue = _toLinear(color.b);
    final l = _cbrt(0.4122214708 * red + 0.5363325363 * green + 0.0514459929 * blue);
    final m = _cbrt(0.2119034982 * red + 0.6806995451 * green + 0.1073969566 * blue);
    final s = _cbrt(0.0883024619 * red + 0.2817188376 * green + 0.6299787005 * blue);
    return <double>[
      0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
      1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
      0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s,
    ];
  }

  static Color _fromOklab(double alpha, double lightness, double a, double b) {
    final l = math.pow(lightness + 0.3963377774 * a + 0.2158037573 * b, 3).toDouble();
    final m = math.pow(lightness - 0.1055613458 * a - 0.0638541728 * b, 3).toDouble();
    final s = math.pow(lightness - 0.0894841775 * a - 1.2914855480 * b, 3).toDouble();
    return _fromLinear(
      alpha,
      4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
      -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
      -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s,
    );
  }

  static double _cbrt(double value) =>
      value < 0 ? -math.pow(-value, 1 / 3).toDouble() : math.pow(value, 1 / 3).toDouble();
}

/// A fill of an image.
final class FiberImageFill extends FiberFill {
  /// The image and how it covers the area.
  final FiberImagePaint image;

  /// A fill of [image].
  const FiberImageFill(this.image);

  @override
  bool get isVisible => (image.opacity ?? 1) > 0;

  @override
  void props(ParityProps props) => props.value('image', image);
}

/// Fills stacked, the first at the bottom.
final class FiberLayeredFill extends FiberFill {
  /// The fills, from the bottom up.
  final List<FiberFill> layers;

  /// [layers] stacked.
  const FiberLayeredFill(this.layers);

  @override
  bool get isVisible => layers.any((layer) => layer.isVisible);

  @override
  void props(ParityProps props) => props.value('layers', layers);
}

/// A fill of colored points blended into each other.
///
/// Until Fiber draws it with a shader, the mesh is drawn with straight
/// blends between its points, which shows faint seams on large areas.
final class FiberMeshFill extends FiberFill {
  /// The points and their colors.
  final FiberMeshGradient mesh;

  /// A fill of [mesh].
  const FiberMeshFill(this.mesh);

  @override
  bool get isVisible => mesh.colors.any((color) => color.a > 0);

  @override
  void props(ParityProps props) => props.value('mesh', mesh);
}

/// A grain laid over a fill.
///
/// Until Fiber draws the grain, the fill shows [base] alone.
final class FiberNoiseFill extends FiberFill {
  /// How strong the grain is, from 0, none, to 1, full.
  final double? opacity;

  /// How large a grain is, in logical pixels.
  final double? scale;

  /// Whether the grain is grey rather than colored.
  final bool? isMonochrome;

  /// The seed of the grain: two fills with the same seed draw the same grain.
  final int? seed;

  /// The fill under the grain, nothing when null.
  final FiberFill? base;

  /// Each value left unset unless given.
  const FiberNoiseFill({this.opacity, this.scale, this.isMonochrome, this.seed, this.base});

  @override
  bool get isVisible => (opacity ?? 0) > 0 || (base?.isVisible ?? false);

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  FiberNoiseFill copyWith({
    double? Function()? opacity,
    double? Function()? scale,
    bool? Function()? isMonochrome,
    int? Function()? seed,
    FiberFill? Function()? base,
  }) => FiberNoiseFill(
    opacity: opacity == null ? this.opacity : opacity(),
    scale: scale == null ? this.scale : scale(),
    isMonochrome: isMonochrome == null ? this.isMonochrome : isMonochrome(),
    seed: seed == null ? this.seed : seed(),
    base: base == null ? this.base : base(),
  );

  @override
  void props(ParityProps props) => props
    ..value('opacity', opacity)
    ..value('scale', scale)
    ..value('isMonochrome', isMonochrome)
    ..value('seed', seed)
    ..value('base', base);
}

/// A motif drawn again and again.
final class FiberPatternFill extends FiberFill {
  /// The motif.
  final FiberPatternKind kind;

  /// The color of the motif.
  final Color color;

  /// The color between the motifs, see-through when null.
  final Color? background;

  /// The distance from one motif to the next, in logical pixels.
  final double? spacing;

  /// The width of a line or the size of a dot, in logical pixels.
  final double? thickness;

  /// The turn of the motif, in turns clockwise: 0.125 slants it by 45°.
  final double? angleTurns;

  /// A motif of [kind] in [color].
  const FiberPatternFill({
    required this.kind,
    required this.color,
    this.background,
    this.spacing,
    this.thickness,
    this.angleTurns,
  });

  @override
  bool get isVisible => color.a > 0 || (background?.a ?? 0) > 0;

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  FiberPatternFill copyWith({
    FiberPatternKind? kind,
    Color? color,
    Color? Function()? background,
    double? Function()? spacing,
    double? Function()? thickness,
    double? Function()? angleTurns,
  }) => FiberPatternFill(
    kind: kind ?? this.kind,
    color: color ?? this.color,
    background: background == null ? this.background : background(),
    spacing: spacing == null ? this.spacing : spacing(),
    thickness: thickness == null ? this.thickness : thickness(),
    angleTurns: angleTurns == null ? this.angleTurns : angleTurns(),
  );

  @override
  void props(ParityProps props) => props
    ..value('kind', kind)
    ..value('color', color)
    ..value('background', background)
    ..value('spacing', spacing)
    ..value('thickness', thickness)
    ..value('angleTurns', angleTurns);
}

/// A fill painted by a fragment shader of the app.
///
/// Until Fiber runs the shader, the fill shows [fallback]; it shows it too
/// where shaders cannot run.
final class FiberShaderFill extends FiberFill {
  /// The shader and its values.
  final FiberShaderRef shader;

  /// The fill shown where the shader does not run.
  final FiberFill fallback;

  /// A fill of [shader], [fallback] elsewhere.
  const FiberShaderFill(this.shader, {required this.fallback});

  @override
  bool get isVisible => true;

  /// These values with those given changed.
  FiberShaderFill copyWith({FiberShaderRef? shader, FiberFill? fallback}) =>
      FiberShaderFill(shader ?? this.shader, fallback: fallback ?? this.fallback);

  @override
  void props(ParityProps props) => props
    ..value('shader', shader)
    ..value('fallback', fallback);
}

/// A fill blended with what lies under it.
final class FiberBlendedFill extends FiberFill {
  /// The fill.
  final FiberFill fill;

  /// How the fill blends with what lies under it, such as multiply or screen.
  final BlendMode blendMode;

  /// The opacity of the fill, from 0 to 1; opaque when null.
  final double? opacity;

  /// [fill] blended by [blendMode].
  const FiberBlendedFill({required this.fill, required this.blendMode, this.opacity});

  @override
  bool get isVisible => fill.isVisible && (opacity ?? 1) > 0;

  /// These values with those given changed; a function given sets its
  /// value, to null too.
  FiberBlendedFill copyWith({FiberFill? fill, BlendMode? blendMode, double? Function()? opacity}) => FiberBlendedFill(
    fill: fill ?? this.fill,
    blendMode: blendMode ?? this.blendMode,
    opacity: opacity == null ? this.opacity : opacity(),
  );

  @override
  void props(ParityProps props) => props
    ..value('fill', fill)
    ..value('blendMode', blendMode)
    ..value('opacity', opacity);
}
