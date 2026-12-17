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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const red = Color(0xFFFF0000);
  const blue = Color(0xFF0000FF);
  const clear = Color(0x00000000);
  const linear = LinearGradient(colors: <Color>[red, blue]);

  group('FiberFill', () {
    test('each kind says whether it paints anything', () {
      // Arrange
      const fills = <FiberFill>[
        FiberFill.none(),
        FiberFill.color(red),
        FiberFill.color(clear),
        FiberFill.gradient(linear),
        FiberFill.image(FiberImagePaint(image: AssetImage('a'), opacity: 0)),
        FiberFill.layers(<FiberFill>[FiberFill.none(), FiberFill.color(red)]),
        FiberFill.mesh(FiberMeshGradient(columns: 2, rows: 1, points: <Offset>[], colors: <Color>[clear])),
        FiberFill.noise(),
        FiberFill.noise(opacity: 0.2),
        FiberFill.noise(base: FiberFill.color(red)),
        FiberFill.pattern(kind: FiberPatternKind.dots, color: clear),
        FiberFill.pattern(kind: FiberPatternKind.grid, color: clear, background: red),
        FiberFill.shader(FiberShaderRef(asset: 'a.frag'), fallback: FiberFill.none()),
        FiberFill.blended(fill: FiberFill.color(red), blendMode: BlendMode.multiply),
        FiberFill.blended(fill: FiberFill.color(red), blendMode: BlendMode.multiply, opacity: 0),
      ];

      // Act
      final visible = <bool>[for (final fill in fills) fill.isVisible];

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
      const none = FiberFill.none();

      // Act
      final between = FiberFill.lerp(const FiberFill.color(red), const FiberFill.color(blue), 0.5);
      final fadingIn = FiberFill.lerp(none, const FiberFill.color(red), 0.5);
      final fadingOut = FiberFill.lerp(const FiberFill.color(red), none, 0.25);

      // Assert
      expect(between, FiberFill.color(Color.lerp(red, blue, 0.5)!));
      expect((fadingIn as FiberColorFill).color.a, closeTo(0.5, 1e-9));
      expect((fadingOut as FiberColorFill).color.a, closeTo(0.75, 1e-9));
      expect(FiberFill.lerp(none, none, 0.5), none);
    });

    test('two gradients blend and keep the space of the nearest one; other pairs swap half way', () {
      // Arrange
      const from = FiberFill.gradient(linear, space: FiberGradientSpace.oklab);
      const to = FiberFill.gradient(LinearGradient(colors: <Color>[blue, red]), hints: <double>[0.3]);
      const pattern = FiberFill.pattern(kind: FiberPatternKind.stripes, color: red);

      // Act
      final early = FiberFill.lerp(from, to, 0.25) as FiberGradientFill;
      final late = FiberFill.lerp(from, to, 0.75) as FiberGradientFill;

      // Assert
      expect(early.space, FiberGradientSpace.oklab);
      expect(early.hints, isNull);
      expect(late.space, isNull);
      expect(late.hints, <double>[0.3]);
      expect(FiberFill.lerp(pattern, from, 0.4), pattern);
      expect(FiberFill.lerp(pattern, from, 0.6), from);
    });

    test('a gradient in sRGB with no hints is painted as it is', () {
      // Arrange
      const fill = FiberGradientFill(linear);
      const single = FiberGradientFill(LinearGradient(colors: <Color>[red, red]), space: FiberGradientSpace.oklch);

      // Act
      final resolved = fill.resolvedGradient;

      // Assert
      expect(identical(resolved, linear), isTrue);
      expect(single.resolvedGradient.colors.length, 9);
    });

    test('a gradient in another space gets stops in between, starting and ending on its own colors', () {
      // Arrange
      final spaces = FiberGradientSpace.values.where((space) => space != FiberGradientSpace.srgb);

      // Act
      final gradients = <Gradient>[
        for (final space in spaces) FiberGradientFill(linear, space: space).resolvedGradient,
      ];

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
      const shorter = FiberGradientFill(linear, space: FiberGradientSpace.oklch);
      const longer = FiberGradientFill(linear, space: FiberGradientSpace.oklchLonger);
      const grey = FiberGradientFill(
        LinearGradient(colors: <Color>[Color(0xFF808080), red]),
        space: FiberGradientSpace.oklch,
      );
      const greyEnd = FiberGradientFill(
        LinearGradient(colors: <Color>[red, Color(0xFF808080)]),
        space: FiberGradientSpace.oklch,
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
      const low = FiberGradientFill(radial, hints: <double>[0.2]);
      const high = FiberGradientFill(sweep, hints: <double>[0.8]);
      const edges = FiberGradientFill(linear, hints: <double>[0]);
      const otherEdge = FiberGradientFill(linear, hints: <double>[1]);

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
      const fill = FiberGradientFill(_OtherGradient(), space: FiberGradientSpace.linear);

      // Act
      final resolved = fill.resolvedGradient;

      // Assert
      expect(resolved, const _OtherGradient());
    });

    test('copyWith of each kind of fill changes the values given alone', () {
      // Arrange
      const gradient = FiberGradientFill(linear, space: FiberGradientSpace.oklab, hints: <double>[0.4]);
      const noise = FiberNoiseFill(opacity: 0.1, scale: 2, isMonochrome: true, seed: 3, base: FiberFill.none());
      const pattern = FiberPatternFill(
        kind: FiberPatternKind.hatch,
        color: red,
        background: blue,
        spacing: 4,
        thickness: 1,
        angleTurns: 0.125,
      );
      const shader = FiberShaderFill(FiberShaderRef(asset: 'a.frag'), fallback: FiberFill.none());
      const blended = FiberBlendedFill(fill: FiberFill.color(red), blendMode: BlendMode.screen, opacity: 0.5);

      // Act
      final gradientChanged = gradient.copyWith(
        space: () => null,
        gradient: const SweepGradient(colors: <Color>[red]),
      );
      final noiseChanged = noise.copyWith(opacity: () => 0.4, base: () => null);
      final patternChanged = pattern.copyWith(kind: FiberPatternKind.dots, background: () => null);
      final shaderChanged = shader.copyWith(fallback: const FiberFill.color(red));
      final blendedChanged = blended.copyWith(opacity: () => null, blendMode: BlendMode.multiply);

      // Assert
      expect(gradientChanged.space, isNull);
      expect(gradientChanged.hints, gradient.hints);
      expect(gradient.copyWith(hints: () => null).hints, isNull);
      expect(noiseChanged, const FiberNoiseFill(opacity: 0.4, scale: 2, isMonochrome: true, seed: 3));
      expect(noise.copyWith(scale: () => 1, isMonochrome: () => null, seed: () => 7).seed, 7);
      expect(patternChanged.kind, FiberPatternKind.dots);
      expect(patternChanged.background, isNull);
      expect(patternChanged.angleTurns, 0.125);
      expect(pattern.copyWith(color: blue, spacing: () => 9, thickness: () => null, angleTurns: () => 0).spacing, 9);
      expect(shaderChanged.fallback, const FiberFill.color(red));
      expect(shader.copyWith(shader: const FiberShaderRef(asset: 'b.frag')).shader.asset, 'b.frag');
      expect(blendedChanged, const FiberBlendedFill(fill: FiberFill.color(red), blendMode: BlendMode.multiply));
      expect(blended.copyWith(fill: const FiberFill.none()).fill, const FiberFill.none());
    });

    test('a complete mesh has a point and a color for every place of its grid', () {
      // Arrange
      const points = <Offset>[Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)];
      const colors = <Color>[red, blue, red, blue];

      // Act
      const complete = FiberMeshGradient(columns: 2, rows: 2, points: points, colors: colors);
      const missing = FiberMeshGradient(columns: 2, rows: 2, points: points, colors: <Color>[red]);

      // Assert
      expect(complete.isComplete, isTrue);
      expect(missing.isComplete, isFalse);
      expect(const FiberFill.mesh(complete).isVisible, isTrue);
    });
  });

  group('FiberImageFilter', () {
    test('each kind gives the filter Flutter draws with', () {
      // Arrange
      const filters = <FiberImageFilter>[
        FiberImageFilter.blur(sigmaX: 1, sigmaY: 2),
        FiberImageFilter.dilate(radiusX: 1, radiusY: 1),
        FiberImageFilter.erode(radiusX: 1, radiusY: 1),
        FiberImageFilter.matrix(matrix4: <double>[1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]),
        FiberImageFilter.compose(
          outer: FiberImageFilter.blur(sigmaX: 1, sigmaY: 1),
          inner: FiberImageFilter.dilate(radiusX: 1, radiusY: 1),
        ),
        FiberImageFilter.color(FiberColorAdjust(grayscale: 1)),
        FiberImageFilter.shader(FiberShaderRef(asset: 'a.frag'), fallback: FiberImageFilter.blur(sigmaX: 3, sigmaY: 3)),
        FiberImageFilter.dropShadow(color: red),
      ];

      // Act
      final converted = <ui.ImageFilter>[for (final filter in filters) filter.toImageFilter()];

      // Assert
      expect(converted, hasLength(filters.length));
      expect(converted[5], const FiberColorAdjust(grayscale: 1).toColorFilter());
      expect(converted[6], ui.ImageFilter.blur(sigmaX: 3, sigmaY: 3));
    });

    test('copyWith of each kind of filter changes the values given alone', () {
      // Arrange
      const blur = FiberBlurFilter(sigmaX: 1, sigmaY: 1, tileMode: TileMode.clamp);
      const dilate = FiberDilateFilter(radiusX: 1, radiusY: 1);
      const erode = FiberErodeFilter(radiusX: 1, radiusY: 1);
      const matrix = FiberMatrixFilter(matrix4: <double>[1], filterQuality: FilterQuality.high);
      const composed = FiberComposedFilter(outer: blur, inner: dilate);
      const shader = FiberShaderFilter(FiberShaderRef(asset: 'a.frag'), fallback: blur);
      const shadow = FiberDropShadowFilter(color: red, offset: Offset(1, 1), blurSigma: 2);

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
        const FiberBlurFilter(sigmaX: 1, sigmaY: 1),
        const FiberDilateFilter(radiusX: 2, radiusY: 1),
        const FiberErodeFilter(radiusX: 1, radiusY: 3),
        const FiberMatrixFilter(matrix4: <double>[1]),
        const FiberComposedFilter(outer: blur, inner: erode),
        const FiberShaderFilter(FiberShaderRef(asset: 'a.frag'), fallback: dilate),
        const FiberDropShadowFilter(color: blue, blurSigma: 2),
      ]);
      expect(blur.copyWith(sigmaX: 4, sigmaY: 5).sigmaY, 5);
      expect(dilate.copyWith(radiusY: 6).radiusY, 6);
      expect(erode.copyWith(radiusX: 7).radiusX, 7);
      expect(matrix.copyWith(matrix4: <double>[2]).matrix4, <double>[2]);
      expect(composed.copyWith(outer: erode).outer, erode);
      expect(shader.copyWith(shader: const FiberShaderRef(asset: 'b.frag')).shader.asset, 'b.frag');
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
