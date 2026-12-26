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

import 'dart:ui' as ui;

import 'package:fiber_app/mobile.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const red = Color(0xFFFF0000);
  const blue = Color(0xFF0000FF);
  const clear = Color(0x00000000);
  const linear = LinearGradient(colors: <Color>[red, blue]);

  group('Fill', () {
    test('each kind says whether it paints anything', () {
      // Arrange
      const fills = <Fill>[
        Fill.none(),
        Fill.color(red),
        Fill.color(clear),
        Fill.gradient(gradient: linear),
        Fill.image(ImagePaint(image: AssetImage('a'), opacity: 0)),
        Fill.layers(<Fill>[Fill.none(), Fill.color(red)]),
        Fill.mesh(MeshGradient(columns: 2, rows: 1, points: <Offset>[], colors: <Color>[clear])),
        Fill.noise(),
        Fill.noise(opacity: 0.2),
        Fill.noise(base: Fill.color(red)),
        Fill.pattern(kind: PatternKind.dots, color: clear),
        Fill.pattern(kind: PatternKind.grid, color: clear, background: red),
        Fill.shader(
          shader: ShaderRef(asset: 'a.frag'),
          fallback: Fill.none(),
        ),
        Fill.blended(fill: Fill.color(red), blendMode: BlendMode.multiply),
        Fill.blended(fill: Fill.color(red), blendMode: BlendMode.multiply, opacity: 0),
      ];

      // Act
      final visible = fills.map((fill) => fill.isVisible).toList();

      // Assert
      expect(visible, <bool>[
        false,
        true,
        false,
        true,
        false,
        true,
        false,
        false,
        true,
        true,
        false,
        true,
        true,
        true,
        false,
      ]);
    });

    test('two colors blend, and a color fades in from nothing and out to nothing', () {
      // Arrange
      const none = Fill.none();

      // Act
      final between = Fill.lerp(const Fill.color(red), const Fill.color(blue), 0.5);
      final fadingIn = Fill.lerp(none, const Fill.color(red), 0.5);
      final fadingOut = Fill.lerp(const Fill.color(red), none, 0.25);

      // Assert
      expect(between, Fill.color(Color.lerp(red, blue, 0.5)!));
      expect((fadingIn as ColorFill).color.a, closeTo(0.5, 1e-9));
      expect((fadingOut as ColorFill).color.a, closeTo(0.75, 1e-9));
      expect(Fill.lerp(none, none, 0.5), none);
    });

    test('blendWith blends a fill with another of its kind and swaps half way with any other', () {
      // Arrange
      const color = Fill.color(red);
      const pattern = Fill.pattern(kind: PatternKind.dots, color: blue);

      // Act
      final blended = color.blendWith(other: const Fill.color(blue), t: 0.5);
      final early = pattern.blendWith(other: color, t: 0.4);
      final late = pattern.blendWith(other: color, t: 0.6);

      // Assert
      expect(blended, Fill.color(Color.lerp(red, blue, 0.5)!));
      expect(early, pattern);
      expect(late, color);
    });

    test('two gradients blend and keep the space of the nearest one; other pairs swap half way', () {
      // Arrange
      const from = Fill.gradient(gradient: linear, space: GradientSpace.oklab);
      const to = Fill.gradient(
        gradient: LinearGradient(colors: <Color>[blue, red]),
        hints: <double>[0.3],
      );
      const pattern = Fill.pattern(kind: PatternKind.stripes, color: red);

      // Act
      final early = Fill.lerp(from, to, 0.25) as GradientFill;
      final late = Fill.lerp(from, to, 0.75) as GradientFill;

      // Assert
      expect(early.space, GradientSpace.oklab);
      expect(early.hints, isNull);
      expect(late.space, isNull);
      expect(late.hints, <double>[0.3]);
      expect(Fill.lerp(pattern, from, 0.4), pattern);
      expect(Fill.lerp(pattern, from, 0.6), from);
    });

    test('a gradient in sRGB with no hints is painted as it is', () {
      // Arrange
      const fill = GradientFill(gradient: linear);
      const single = GradientFill(
        gradient: LinearGradient(colors: <Color>[red, red]),
        space: GradientSpace.oklch,
      );

      // Act
      final resolved = fill.resolvedGradient;

      // Assert
      expect(identical(resolved, linear), isTrue);
      expect(single.resolvedGradient.colors.length, 9);
    });

    test('a gradient in another space gets stops in between, starting and ending on its own colors', () {
      // Arrange
      final spaces = GradientSpace.values.where((space) => space != GradientSpace.srgb);

      // Act
      final gradients = spaces.map((space) => GradientFill(gradient: linear, space: space).resolvedGradient).toList();

      // Assert
      for (final gradient in gradients) {
        expect(gradient.colors.length, 9);
        expect(gradient.stops, hasLength(9));
        expect(gradient.colors.first, red);
        expect(gradient.colors.last.b, closeTo(1, 1e-3));
        expect(gradient.colors.last.r, closeTo(0, 1e-3));
      }
      expect(gradients[0].colors[4], isNot(Color.lerp(red, blue, 0.5)));
    });

    test('oklch keeps the colors vivid, and the longer hue turns the other way round', () {
      // Arrange
      const shorter = GradientFill(gradient: linear, space: GradientSpace.oklch);
      const longer = GradientFill(gradient: linear, space: GradientSpace.oklchLonger);
      const grey = GradientFill(
        gradient: LinearGradient(colors: <Color>[Color(0xFF808080), red]),
        space: GradientSpace.oklch,
      );
      const greyEnd = GradientFill(
        gradient: LinearGradient(colors: <Color>[red, Color(0xFF808080)]),
        space: GradientSpace.oklch,
      );

      // Act
      final middle = shorter.resolvedGradient.colors[4];
      final longMiddle = longer.resolvedGradient.colors[4];

      // Assert
      expect(middle, isNot(longMiddle));
      expect(middle.r + middle.b, greaterThan(Color.lerp(red, blue, 0.5)!.r));
      expect(grey.resolvedGradient.colors, hasLength(9));
      expect(greyEnd.resolvedGradient.colors, hasLength(9));
    });

    test('hints move the middle of each blend toward one stop, and keep the kind of gradient', () {
      // Arrange
      const radial = RadialGradient(colors: <Color>[red, blue, red], stops: <double>[0, 0.2, 1]);
      const sweep = SweepGradient(colors: <Color>[red, blue]);
      const low = GradientFill(gradient: radial, hints: <double>[0.2]);
      const high = GradientFill(gradient: sweep, hints: <double>[0.8]);
      const edges = GradientFill(gradient: linear, hints: <double>[0]);
      const otherEdge = GradientFill(gradient: linear, hints: <double>[1]);

      // Act
      final lowGradient = low.resolvedGradient;
      final highGradient = high.resolvedGradient;

      // Assert
      expect(lowGradient, isA<RadialGradient>());
      expect(lowGradient.colors, hasLength(17));
      expect(lowGradient.stops![8], closeTo(0.2, 1e-9));
      expect(lowGradient.colors[4].b, greaterThan(0.5));
      expect(highGradient, isA<SweepGradient>());
      expect(highGradient.colors[4].b, lessThan(0.5));
      expect(edges.resolvedGradient.colors[1].b, closeTo(1, 1e-9));
      expect(otherEdge.resolvedGradient.colors[7].r, closeTo(1, 1e-9));
    });

    test('a gradient Fiber does not know is painted as it is', () {
      // Arrange
      const fill = GradientFill(gradient: _OtherGradient(), space: GradientSpace.linear);

      // Act
      final resolved = fill.resolvedGradient;

      // Assert
      expect(resolved, const _OtherGradient());
    });

    test('copyWith of each kind of fill changes the values given alone', () {
      // Arrange
      const gradient = GradientFill(gradient: linear, space: GradientSpace.oklab, hints: <double>[0.4]);
      const noise = NoiseFill(opacity: 0.1, scale: 2, isMonochrome: true, seed: 3, base: Fill.none());
      const pattern = PatternFill(
        kind: PatternKind.hatch,
        color: red,
        background: blue,
        spacing: 4,
        thickness: 1,
        angleTurns: 0.125,
      );
      const shader = ShaderFill(
        shader: ShaderRef(asset: 'a.frag'),
        fallback: Fill.none(),
      );
      const blended = BlendedFill(fill: Fill.color(red), blendMode: BlendMode.screen, opacity: 0.5);

      // Act
      final gradientChanged = gradient.copyWith(
        space: () => null,
        gradient: const SweepGradient(colors: <Color>[red]),
      );
      final noiseChanged = noise.copyWith(opacity: () => 0.4, base: () => null);
      final patternChanged = pattern.copyWith(kind: PatternKind.dots, background: () => null);
      final shaderChanged = shader.copyWith(fallback: const Fill.color(red));
      final blendedChanged = blended.copyWith(opacity: () => null, blendMode: BlendMode.multiply);

      // Assert
      expect(gradientChanged.space, isNull);
      expect(gradientChanged.hints, gradient.hints);
      expect(gradient.copyWith(hints: () => null).hints, isNull);
      expect(noiseChanged, const NoiseFill(opacity: 0.4, scale: 2, isMonochrome: true, seed: 3));
      expect(noise.copyWith(scale: () => 1, isMonochrome: () => null, seed: () => 7).seed, 7);
      expect(patternChanged.kind, PatternKind.dots);
      expect(patternChanged.background, isNull);
      expect(patternChanged.angleTurns, 0.125);
      expect(pattern.copyWith(color: blue, spacing: () => 9, thickness: () => null, angleTurns: () => 0).spacing, 9);
      expect(shaderChanged.fallback, const Fill.color(red));
      expect(shader.copyWith(shader: const ShaderRef(asset: 'b.frag')).shader.asset, 'b.frag');
      expect(blendedChanged, const BlendedFill(fill: Fill.color(red), blendMode: BlendMode.multiply));
      expect(blended.copyWith(fill: const Fill.none()).fill, const Fill.none());
    });

    test('a complete mesh has a point and a color for every place of its grid', () {
      // Arrange
      const points = <Offset>[Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)];
      const colors = <Color>[red, blue, red, blue];

      // Act
      const complete = MeshGradient(columns: 2, rows: 2, points: points, colors: colors);
      const missing = MeshGradient(columns: 2, rows: 2, points: points, colors: <Color>[red]);

      // Assert
      expect(complete.isComplete, isTrue);
      expect(missing.isComplete, isFalse);
      expect(const Fill.mesh(complete).isVisible, isTrue);
    });
  });

  group('ContentFilter', () {
    test('each kind gives the filter Flutter draws with', () {
      // Arrange
      const filters = <ContentFilter>[
        ContentFilter.blur(sigmaX: 1, sigmaY: 2),
        ContentFilter.dilate(radiusX: 1, radiusY: 1),
        ContentFilter.erode(radiusX: 1, radiusY: 1),
        ContentFilter.matrix(matrix4: <double>[1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]),
        ContentFilter.compose(
          outer: ContentFilter.blur(sigmaX: 1, sigmaY: 1),
          inner: ContentFilter.dilate(radiusX: 1, radiusY: 1),
        ),
        ContentFilter.color(ColorAdjust(grayscale: 1)),
        ContentFilter.shader(
          shader: ShaderRef(asset: 'a.frag'),
          fallback: ContentFilter.blur(sigmaX: 3, sigmaY: 3),
        ),
        ContentFilter.dropShadow(color: red),
      ];

      // Act
      final converted = filters.map((filter) => filter.toImageFilter()).toList();

      // Assert
      expect(converted, hasLength(filters.length));
      expect(converted[5], const ColorAdjust(grayscale: 1).toColorFilter());
      expect(converted[6], ui.ImageFilter.blur(sigmaX: 3, sigmaY: 3));
    });

    test('copyWith of each kind of filter changes the values given alone', () {
      // Arrange
      const blur = BlurFilter(sigmaX: 1, sigmaY: 1, tileMode: TileMode.clamp);
      const dilate = DilateFilter(radiusX: 1, radiusY: 1);
      const erode = ErodeFilter(radiusX: 1, radiusY: 1);
      const matrix = MatrixFilter(matrix4: <double>[1], filterQuality: FilterQuality.high);
      const composed = ComposedFilter(outer: blur, inner: dilate);
      const shader = ShaderFilter(
        shader: ShaderRef(asset: 'a.frag'),
        fallback: blur,
      );
      const shadow = DropShadowFilter(color: red, offset: Offset(1, 1), blurSigma: 2);

      // Act
      final changed = <Object>[
        blur.copyWith(tileMode: () => null),
        dilate.copyWith(radiusX: 2),
        erode.copyWith(radiusY: 3),
        matrix.copyWith(filterQuality: () => null),
        composed.copyWith(inner: erode),
        shader.copyWith(fallback: dilate),
        shadow.copyWith(offset: () => null, color: blue),
      ];

      // Assert
      expect(changed, <Object>[
        const BlurFilter(sigmaX: 1, sigmaY: 1),
        const DilateFilter(radiusX: 2, radiusY: 1),
        const ErodeFilter(radiusX: 1, radiusY: 3),
        const MatrixFilter(matrix4: <double>[1]),
        const ComposedFilter(outer: blur, inner: erode),
        const ShaderFilter(
          shader: ShaderRef(asset: 'a.frag'),
          fallback: dilate,
        ),
        const DropShadowFilter(color: blue, blurSigma: 2),
      ]);
      expect(blur.copyWith(sigmaX: 4, sigmaY: 5).sigmaY, 5);
      expect(dilate.copyWith(radiusY: 6).radiusY, 6);
      expect(erode.copyWith(radiusX: 7).radiusX, 7);
      expect(matrix.copyWith(matrix4: <double>[2]).matrix4, <double>[2]);
      expect(composed.copyWith(outer: erode).outer, erode);
      expect(shader.copyWith(shader: const ShaderRef(asset: 'b.frag')).shader.asset, 'b.frag');
      expect(shadow.copyWith(blurSigma: () => null).blurSigma, isNull);
    });
  });
}

/// A gradient of no kind Fiber knows.
final class _OtherGradient extends Gradient {
  const _OtherGradient() : super(colors: const <Color>[Color(0xFFFF0000), Color(0xFF0000FF)]);

  @override
  Shader createShader(Rect rect, {TextDirection? textDirection}) =>
      const LinearGradient(colors: <Color>[Color(0xFFFF0000), Color(0xFF0000FF)]).createShader(rect);

  @override
  Gradient scale(double factor) => this;

  @override
  Gradient withOpacity(double opacity) => this;
}
