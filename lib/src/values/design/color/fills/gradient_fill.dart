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

part of '../fill.dart';

/// A fill of a gradient, blended in the color space asked.
final class GradientFill extends Fill {
  static const int _stepsPerSegment = 8;

  /// The gradient: a `LinearGradient`, a `RadialGradient` or a
  /// `SweepGradient`.
  final Gradient gradient;

  /// The color space the colors blend in, sRGB as Flutter does when null.
  final GradientSpace? space;

  /// Where the middle of each blend falls between two stops, one value per
  /// pair of stops, from 0 to 1: 0.5 is the plain middle, 0.2 brings it
  /// near the first stop.
  final List<double>? hints;

  /// A fill of [gradient].
  const GradientFill({required this.gradient, this.space, this.hints});

  @override
  bool get isVisible => gradient.colors.any((color) => color.a > 0);

  /// The gradient Flutter paints: [gradient] itself in sRGB with no hints,
  /// or the same gradient with stops added in between, computed in [space]
  /// and eased by [hints].
  Gradient get resolvedGradient {
    final space = this.space ?? GradientSpace.srgb;
    final hints = this.hints;
    final colors = gradient.colors;
    if ((space == GradientSpace.srgb && hints == null) || colors.length < 2) return gradient;
    final stops = gradient.stops ?? <double>[for (var i = 0; i < colors.length; i++) i / (colors.length - 1)];
    final resolvedColors = <Color>[colors.first];
    final resolvedStops = <double>[stops.first];
    for (var segment = 0; segment < colors.length - 1; segment++) {
      final hint = hints != null && segment < hints.length ? hints[segment] : 0.5;
      for (var step = 1; step <= _stepsPerSegment; step++) {
        final progress = step / _stepsPerSegment;
        resolvedColors.add(
          _blend(
            a: colors[segment],
            b: colors[segment + 1],
            t: _hinted(progress: progress, hint: hint),
            space: space,
          ),
        );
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
  GradientFill copyWith({Gradient? gradient, GradientSpace? Function()? space, List<double>? Function()? hints}) =>
      GradientFill(
        gradient: gradient ?? this.gradient,
        space: space == null ? this.space : space(),
        hints: hints == null ? this.hints : hints(),
      );

  @override
  void props(ParityProps props) => props
    ..value(name: 'gradient', value: gradient)
    ..value(name: 'space', value: space)
    ..value(name: 'hints', value: hints);

  static double _hinted({required double progress, required double hint}) {
    if (hint <= 0) return 1;
    if (hint >= 1) return 0;
    if (hint == 0.5) return progress;
    return math.pow(progress, math.log(0.5) / math.log(hint)).toDouble();
  }

  static Color _blend({required Color a, required Color b, required double t, required GradientSpace space}) {
    final alpha = a.a + (b.a - a.a) * t;
    switch (space) {
      case GradientSpace.srgb:
        return Color.lerp(a, b, t) ?? b;
      case GradientSpace.linear:
        return _fromLinear(
          alpha: alpha,
          red: _toLinear(a.r) + (_toLinear(b.r) - _toLinear(a.r)) * t,
          green: _toLinear(a.g) + (_toLinear(b.g) - _toLinear(a.g)) * t,
          blue: _toLinear(a.b) + (_toLinear(b.b) - _toLinear(a.b)) * t,
        );
      case GradientSpace.oklab:
        final from = _oklab(a);
        final to = _oklab(b);
        return _fromOklab(
          alpha: alpha,
          lightness: from[0] + (to[0] - from[0]) * t,
          a: from[1] + (to[1] - from[1]) * t,
          b: from[2] + (to[2] - from[2]) * t,
        );
      case GradientSpace.oklch:
      case GradientSpace.oklchLonger:
        final from = _oklab(a);
        final to = _oklab(b);
        final fromChroma = math.sqrt(from[1] * from[1] + from[2] * from[2]);
        final toChroma = math.sqrt(to[1] * to[1] + to[2] * to[2]);
        var fromHue = math.atan2(from[2], from[1]);
        var toHue = math.atan2(to[2], to[1]);
        var delta = toHue - fromHue;
        if (delta > math.pi) delta -= 2 * math.pi;
        if (delta < -math.pi) delta += 2 * math.pi;
        if (space == GradientSpace.oklchLonger && delta != 0) delta -= delta.sign * 2 * math.pi;
        if (fromChroma < 1e-4) fromHue = toHue;
        if (toChroma < 1e-4) toHue = fromHue;
        final hue = fromChroma < 1e-4 || toChroma < 1e-4 ? fromHue : fromHue + delta * t;
        final chroma = fromChroma + (toChroma - fromChroma) * t;
        return _fromOklab(
          alpha: alpha,
          lightness: from[0] + (to[0] - from[0]) * t,
          a: chroma * math.cos(hue),
          b: chroma * math.sin(hue),
        );
    }
  }

  static double _toLinear(double channel) =>
      channel <= 0.04045 ? channel / 12.92 : math.pow((channel + 0.055) / 1.055, 2.4).toDouble();

  static double _toGamma(double channel) {
    final clamped = channel.clamp(0.0, 1.0);
    return clamped <= 0.0031308 ? clamped * 12.92 : 1.055 * math.pow(clamped, 1 / 2.4) - 0.055;
  }

  static Color _fromLinear({required double alpha, required double red, required double green, required double blue}) =>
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

  static Color _fromOklab({required double alpha, required double lightness, required double a, required double b}) {
    final l = math.pow(lightness + 0.3963377774 * a + 0.2158037573 * b, 3).toDouble();
    final m = math.pow(lightness - 0.1055613458 * a - 0.0638541728 * b, 3).toDouble();
    final s = math.pow(lightness - 0.0894841775 * a - 1.2914855480 * b, 3).toDouble();
    return _fromLinear(
      alpha: alpha,
      red: 4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
      green: -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
      blue: -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s,
    );
  }

  static double _cbrt(double value) =>
      value < 0 ? -math.pow(-value, 1 / 3).toDouble() : math.pow(value, 1 / 3).toDouble();

  @override
  Fill blendWith({required Fill other, required double t}) => switch (other) {
    final GradientFill to => GradientFill(
      gradient: Gradient.lerp(gradient, to.gradient, t) ?? to.gradient,
      space: t < 0.5 ? space : to.space,
      hints: t < 0.5 ? hints : to.hints,
    ),
    _ => super.blendWith(other: other, t: t),
  };
}
