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

import 'package:fiber_app/mobile.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/surface_harness.dart';

const Color _red = Color(0xFFFF0000);
const Color _blue = Color(0xFF0000FF);
const Color _green = Color(0xFF00FF00);

final Uint8List _pixel = Uint8List.fromList(<int>[
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, //
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
  0x89, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0xF8, 0xCF, 0xC0, 0xF0,
  0x1F, 0x00, 0x05, 0x00, 0x01, 0xFF, 0x89, 0x99, 0x3D, 0x1D, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45,
  0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

SurfaceStyle _filled({required Fill fill, Shape? shape}) => SurfaceStyle(
  shape: shape == null ? null : ShapeFacet(shape: States<Shape>.all(shape)),
  background: BackgroundFacet(fill: States<Fill>.all(fill)),
);

SurfaceStyle _bordered({required StrokeSides sides, Shape? shape}) => SurfaceStyle(
  shape: shape == null ? null : ShapeFacet(shape: States<Shape>.all(shape)),
  border: BorderFacet(sides: States<StrokeSides>.all(sides)),
);

RenderObject _painted(WidgetTester tester) =>
    tester.renderObject(find.descendant(of: find.byType(RawSurface), matching: find.byType(CustomPaint)).first);

void main() {
  group('fills', () {
    testWidgets('a color fills the outline', (tester) async {
      // Arrange
      final style = _filled(fill: const Fill.color(_red));

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );

      // Assert
      expect(_painted(tester), paints..path(color: _red));
    });

    testWidgets('a gradient fills the outline with its shader', (tester) async {
      // Arrange
      final style = _filled(
        fill: const Fill.gradient(gradient: LinearGradient(colors: <Color>[_red, _blue])),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );

      // Assert
      expect(
        _painted(tester),
        paints..something((_, arguments) => arguments.whereType<Paint>().any((paint) => paint.shader != null)),
      );
    });

    testWidgets('layers, patterns, noise, meshes, shaders and blends each draw something', (tester) async {
      // Arrange
      final fills = <Fill>[
        const Fill.layers(<Fill>[Fill.color(_red), Fill.color(_blue)]),
        for (final kind in PatternKind.values)
          Fill.pattern(kind: kind, color: _blue, background: _red, spacing: 6, thickness: 1, angleTurns: 0.125),
        const Fill.noise(opacity: 0.2, seed: 3, base: Fill.color(_red)),
        const Fill.noise(isMonochrome: false, scale: 2),
        const Fill.mesh(
          MeshGradient(
            columns: 2,
            rows: 2,
            points: <Offset>[Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)],
            colors: <Color>[_red, _blue, _green, _red],
          ),
        ),
        const Fill.mesh(MeshGradient(columns: 2, rows: 2, points: <Offset>[], colors: <Color>[_green])),
        const Fill.shader(
          shader: ShaderRef(asset: 'shaders/glow.frag'),
          fallback: Fill.color(_green),
        ),
        const Fill.blended(fill: Fill.color(_blue), blendMode: BlendMode.multiply, opacity: 0.5),
      ];

      for (final fill in fills) {
        // Act
        await pumpSurface(
          tester: tester,
          surface: RawSurface(
            style: _filled(fill: fill),
            child: content,
          ),
        );

        // Assert
        expect(tester.takeException(), isNull);
        expect(_painted(tester), paints..save(), reason: '$fill');
      }
    });

    testWidgets('an image is drawn inside the outline once it has loaded, and let go with the surface', (tester) async {
      // Arrange
      final image = Fill.image(ImagePaint(image: MemoryImage(_pixel), fit: BoxFit.cover));

      // Act
      await tester.runAsync(() async {
        await pumpSurface(
          tester: tester,
          surface: RawSurface(
            style: _filled(fill: image, shape: const OvalShape()),
            child: content,
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump();
      final painted = _painted(tester);
      await pumpSurface(tester: tester, surface: const SizedBox());

      // Assert
      expect(painted, paints..clipPath());
      expect(tester.takeException(), isNull);
    });

    testWidgets('the background paints its area, under the border, and through a backdrop with its tint', (
      tester,
    ) async {
      // Arrange
      const style = SurfaceStyle(
        background: BackgroundFacet(
          fill: States<Fill>.all(Fill.color(_red)),
          area: PaintArea.paddingBox,
          blendMode: BlendMode.multiply,
          isIsolated: true,
        ),
        border: BorderFacet(
          sides: States<StrokeSides>.all(StrokeSides.all(StrokeSide(fill: Fill.color(_blue), width: 4))),
        ),
        effects: EffectsFacet(
          backdrop: States<Backdrop>.all(
            Backdrop(blurSigma: 8, tint: Fill.color(_green), saturation: 1.4, brightness: 1.1),
          ),
        ),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: const RawSurface(style: style, child: content),
      );

      // Assert
      expect(find.byType(BackdropFilter), findsOneWidget);
      expect(_painted(tester), paints..path(color: _blue, style: PaintingStyle.stroke));
      expect(tester.takeException(), isNull);
    });
  });

  group('borders', () {
    testWidgets('every style of line strokes the outline, on every shape', (tester) async {
      // Arrange
      const shapes = <Shape?>[
        null,
        RoundedShape(BorderRadius.all(Radius.circular(8))),
        PillShape(),
        OvalShape(),
        BeveledShape(BorderRadius.all(Radius.circular(6))),
      ];

      for (final shape in shapes) {
        for (final style in StrokeStyle.values) {
          for (final align in StrokeAlign.values) {
            // Act
            await pumpSurface(
              tester: tester,
              surface: RawSurface(
                style: _bordered(
                  sides: StrokeSides.all(
                    StrokeSide(
                      fill: const Fill.color(_blue),
                      width: 3,
                      style: style,
                      align: align,
                      cap: StrokeCap.round,
                      join: StrokeJoin.round,
                    ),
                  ),
                  shape: shape,
                ),
                child: content,
              ),
            );

            // Assert
            expect(tester.takeException(), isNull, reason: '$shape $style $align');
          }
        }
      }
    });

    testWidgets('a wavy line follows its wave along the outline', (tester) async {
      // Arrange
      final style = _bordered(
        sides: const StrokeSides.all(
          StrokeSide(
            fill: Fill.color(_blue),
            width: 1,
            style: StrokeStyle.wavy,
            wave: Wave(amplitude: 2, wavelength: 8),
          ),
        ),
        shape: const PillShape(),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: RawSurface(style: style, child: content),
      );

      // Assert
      expect(_painted(tester), paints..path(color: _blue, style: PaintingStyle.stroke));
    });

    testWidgets('sides of their own are each drawn on their edge, with dashes and gradients', (tester) async {
      // Arrange
      final sides = <StrokeSides>[
        const StrokeSides(
          top: StrokeSide(fill: Fill.color(_red), width: 2),
          bottom: StrokeSide(fill: Fill.color(_blue), width: 4, style: StrokeStyle.dashed),
          start: StrokeSide(fill: Fill.color(_green), width: 1, style: StrokeStyle.inset),
          end: StrokeSide(fill: Fill.color(_green), width: 1, style: StrokeStyle.outset),
        ),
        const StrokeSides.symmetric(
          vertical: StrokeSide(
            fill: Fill.gradient(gradient: LinearGradient(colors: <Color>[_red, _blue])),
            width: 2,
            style: StrokeStyle.dotted,
            dashPattern: <double>[2, 2],
            dashOffset: 1,
          ),
          horizontal: StrokeSide(fill: Fill.color(_red), width: 0.5, style: StrokeStyle.groove),
        ),
      ];

      for (final side in sides) {
        // Act
        await pumpSurface(
          tester: tester,
          surface: RawSurface(
            style: _bordered(sides: side, shape: const RoundedShape(BorderRadius.all(Radius.circular(4)))),
            child: content,
          ),
        );

        // Assert
        expect(tester.takeException(), isNull);
        expect(_painted(tester), paints..clipPath());
      }
    });

    testWidgets('a border over the content, set off and ringed, is drawn by the painter in front', (tester) async {
      // Arrange
      const style = SurfaceStyle(
        border: BorderFacet(
          sides: States<StrokeSides>.all(StrokeSides.all(StrokeSide(fill: Fill.color(_blue), width: 2))),
          isPaintedOverContent: true,
          offset: 2,
          rings: <StrokeSides>[StrokeSides.all(StrokeSide(fill: Fill.color(_red), width: 1))],
        ),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: const RawSurface(style: style, child: content),
      );
      final front = tester
          .widgetList<CustomPaint>(find.descendant(of: find.byType(RawSurface), matching: find.byType(CustomPaint)))
          .first;

      // Assert
      expect(front.foregroundPainter, isNotNull);
      expect(tester.takeException(), isNull);
    });
  });

  group('shadows', () {
    testWidgets('outer, inner, spread, knocked out and long shadows each draw', (tester) async {
      // Arrange
      const layers = ShadowLayers(
        layers: <ShadowLayer>[
          ShadowLayer(color: _red, blurRadius: 6, spreadRadius: 2, offset: Offset(1, 2)),
          ShadowLayer(color: _blue, blurRadius: 3, isInner: true, offset: Offset(0, 1)),
          ShadowLayer(color: _blue, spreadRadius: 1, isInner: true),
          ShadowLayer(color: _green, isKnockedOut: true, blurRadius: 2),
          ShadowLayer(color: _green, longShadow: LongShadow(angleTurns: 0.125, length: 12)),
          ShadowLayer(
            fill: Fill.gradient(gradient: LinearGradient(colors: <Color>[_red, _blue])),
            blurRadius: 4,
            blurStyle: BlurStyle.outer,
            blendMode: BlendMode.multiply,
          ),
        ],
      );
      const style = SurfaceStyle(
        shape: ShapeFacet(shape: States<Shape>.all(PillShape())),
        background: BackgroundFacet(fill: States<Fill>.all(Fill.color(_red))),
        shadow: ShadowFacet(layers: States<ShadowLayers>.all(layers)),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: const RawSurface(style: style, child: content),
      );

      // Assert
      expect(tester.takeException(), isNull);
      expect(_painted(tester), paints..path(color: _red));
    });
  });

  group('effects', () {
    testWidgets('a shimmer sweeps while the system allows motion, and pulses when asked', (tester) async {
      // Arrange
      SurfaceStyle style(ShimmerMode mode) => SurfaceStyle(
        effects: EffectsFacet(
          shimmer: Shimmer(
            baseColor: _red,
            highlightColor: _blue,
            period: const Duration(milliseconds: 400),
            mode: mode,
            isReversed: true,
          ),
        ),
      );

      for (final mode in ShimmerMode.values) {
        // Act
        await pumpSurface(
          tester: tester,
          surface: RawSurface(style: style(mode), child: content),
        );
        await tester.pump(const Duration(milliseconds: 100));

        // Assert
        expect(_painted(tester), paints..path(), reason: '$mode');
      }
      await pumpSurface(tester: tester, surface: const SizedBox());
    });

    testWidgets('a transform, a filter, a color change and a mask apply to the surface and its content', (
      tester,
    ) async {
      // Arrange
      const style = SurfaceStyle(
        effects: EffectsFacet(
          transform: States<Transformation>.all(
            Transformation(
              rotationTurns: 0.01,
              scale: 0.9,
              translation: AdaptiveOffset(dx: 2, dy: 0),
              perspective: 0.001,
            ),
          ),
          imageFilter: States<ContentFilter>.all(ContentFilter.blur(sigmaX: 1, sigmaY: 1)),
          colorAdjust: States<ColorAdjust>.all(ColorAdjust(grayscale: 1)),
          mask: States<Mask>.all(
            Mask(
              fill: Fill.gradient(gradient: LinearGradient(colors: <Color>[_red, Color(0x00000000)])),
            ),
          ),
          clip: Clip.hardEdge,
          opacity: States<double>.all(0.8),
        ),
        foreground: ForegroundFacet(
          color: States<Color>.all(_red),
          iconColor: States<Color>.all(_blue),
          iconSize: States<double>.all(18),
          opacity: States<double>.all(0.5),
        ),
        typography: TypographyFacet(style: States<TextStyle>.all(TextStyle(fontSize: 13))),
      );

      // Act
      await pumpSurface(
        tester: tester,
        surface: const RawSurface(
          style: style,
          child: Text('Hi', key: contentKey),
        ),
      );

      // Assert
      expect(find.byType(ShaderMask), findsOneWidget);
      expect(find.byType(ImageFiltered), findsOneWidget);
      expect(find.byType(ColorFiltered), findsOneWidget);
      expect(tester.widget<Opacity>(find.byType(Opacity).first).opacity, 0.8);
      expect(DefaultTextStyle.of(tester.element(find.byKey(contentKey))).style.fontSize, 13);
      expect(IconTheme.of(tester.element(find.byKey(contentKey))).size, 18);
      expect(tester.getSize(find.byKey(contentKey)), isNot(Size.zero));
    });
  });
}
