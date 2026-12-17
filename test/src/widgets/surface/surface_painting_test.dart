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

import 'package:fiber_app/fiber_app.dart';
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

FiberSurfaceStyle _filled(FiberFill fill, {FiberShape? shape}) => FiberSurfaceStyle(
  shape: shape == null ? null : FiberShapeFacet(shape: FiberStates<FiberShape>.all(shape)),
  background: FiberBackgroundFacet(fill: FiberStates<FiberFill>.all(fill)),
);

FiberSurfaceStyle _bordered(FiberBorderSides sides, {FiberShape? shape}) => FiberSurfaceStyle(
  shape: shape == null ? null : FiberShapeFacet(shape: FiberStates<FiberShape>.all(shape)),
  border: FiberBorderFacet(sides: FiberStates<FiberBorderSides>.all(sides)),
);

RenderObject _painted(WidgetTester tester) =>
    tester.renderObject(find.descendant(of: find.byType(FiberSurface), matching: find.byType(CustomPaint)).first);

void main() {
  group('fills', () {
    testWidgets('a color fills the outline', (tester) async {
      // Arrange
      final style = _filled(const FiberFill.color(_red));

      // Act
      await pumpSurface(tester, FiberSurface(style: style, child: content));

      // Assert
      expect(_painted(tester), paints..path(color: _red));
    });

    testWidgets('a gradient fills the outline with its shader', (tester) async {
      // Arrange
      final style = _filled(const FiberFill.gradient(LinearGradient(colors: <Color>[_red, _blue])));

      // Act
      await pumpSurface(tester, FiberSurface(style: style, child: content));

      // Assert
      expect(
        _painted(tester),
        paints..something((method, arguments) => arguments.whereType<Paint>().any((paint) => paint.shader != null)),
      );
    });

    testWidgets('layers, patterns, noise, meshes, shaders and blends each draw something', (tester) async {
      // Arrange
      final fills = <FiberFill>[
        const FiberFill.layers(<FiberFill>[FiberFill.color(_red), FiberFill.color(_blue)]),
        for (final kind in FiberPatternKind.values)
          FiberFill.pattern(kind: kind, color: _blue, background: _red, spacing: 6, thickness: 1, angleTurns: 0.125),
        const FiberFill.noise(opacity: 0.2, seed: 3, base: FiberFill.color(_red)),
        const FiberFill.noise(isMonochrome: false, scale: 2),
        const FiberFill.mesh(
          FiberMeshGradient(
            columns: 2,
            rows: 2,
            points: <Offset>[Offset(0, 0), Offset(1, 0), Offset(0, 1), Offset(1, 1)],
            colors: <Color>[_red, _blue, _green, _red],
          ),
        ),
        const FiberFill.mesh(FiberMeshGradient(columns: 2, rows: 2, points: <Offset>[], colors: <Color>[_green])),
        const FiberFill.shader(FiberShaderRef(asset: 'shaders/glow.frag'), fallback: FiberFill.color(_green)),
        const FiberFill.blended(fill: FiberFill.color(_blue), blendMode: BlendMode.multiply, opacity: 0.5),
      ];

      for (final fill in fills) {
        // Act
        await pumpSurface(tester, FiberSurface(style: _filled(fill), child: content));

        // Assert
        expect(tester.takeException(), isNull);
        expect(_painted(tester), paints..save(), reason: '$fill');
      }
    });

    testWidgets('an image is drawn inside the outline once it has loaded, and let go with the surface', (tester) async {
      // Arrange
      final image = FiberFill.image(FiberImagePaint(image: MemoryImage(_pixel), fit: BoxFit.cover));

      // Act
      await tester.runAsync(() async {
        await pumpSurface(
          tester,
          FiberSurface(
            style: _filled(image, shape: const FiberOvalShape()),
            child: content,
          ),
        );
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump();
      final painted = _painted(tester);
      await pumpSurface(tester, const SizedBox());

      // Assert
      expect(painted, paints..clipPath());
      expect(tester.takeException(), isNull);
    });

    testWidgets('the background paints its area, under the border, and through a backdrop with its tint', (
      tester,
    ) async {
      // Arrange
      const style = FiberSurfaceStyle(
        background: FiberBackgroundFacet(
          fill: FiberStates<FiberFill>.all(FiberFill.color(_red)),
          area: FiberPaintArea.paddingBox,
          blendMode: BlendMode.multiply,
          isIsolated: true,
        ),
        border: FiberBorderFacet(
          sides: FiberStates<FiberBorderSides>.all(
            FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(_blue), width: 4)),
          ),
        ),
        effects: FiberEffectsFacet(
          backdrop: FiberStates<FiberBackdrop>.all(
            FiberBackdrop(blurSigma: 8, tint: FiberFill.color(_green), saturation: 1.4, brightness: 1.1),
          ),
        ),
      );

      // Act
      await pumpSurface(tester, const FiberSurface(style: style, child: content));

      // Assert
      expect(find.byType(BackdropFilter), findsOneWidget);
      expect(_painted(tester), paints..path(color: _blue, style: PaintingStyle.stroke));
      expect(tester.takeException(), isNull);
    });
  });

  group('borders', () {
    testWidgets('every style of line strokes the outline, on every shape', (tester) async {
      // Arrange
      const shapes = <FiberShape?>[
        null,
        FiberRoundedShape(radius: BorderRadius.all(Radius.circular(8))),
        FiberPillShape(),
        FiberOvalShape(),
        FiberBeveledShape(cut: BorderRadius.all(Radius.circular(6))),
      ];

      for (final shape in shapes) {
        for (final style in FiberStrokeStyle.values) {
          for (final align in FiberStrokeAlign.values) {
            // Act
            await pumpSurface(
              tester,
              FiberSurface(
                style: _bordered(
                  FiberBorderSides.all(
                    FiberBorderSide(
                      fill: const FiberFill.color(_blue),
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
        const FiberBorderSides.all(
          FiberBorderSide(
            fill: FiberFill.color(_blue),
            width: 1,
            style: FiberStrokeStyle.wavy,
            wave: FiberWave(amplitude: 2, wavelength: 8),
          ),
        ),
        shape: const FiberPillShape(),
      );

      // Act
      await pumpSurface(tester, FiberSurface(style: style, child: content));

      // Assert
      expect(_painted(tester), paints..path(color: _blue, style: PaintingStyle.stroke));
    });

    testWidgets('sides of their own are each drawn on their edge, with dashes and gradients', (tester) async {
      // Arrange
      final sides = <FiberBorderSides>[
        const FiberBorderSides(
          top: FiberBorderSide(fill: FiberFill.color(_red), width: 2),
          bottom: FiberBorderSide(fill: FiberFill.color(_blue), width: 4, style: FiberStrokeStyle.dashed),
          start: FiberBorderSide(fill: FiberFill.color(_green), width: 1, style: FiberStrokeStyle.inset),
          end: FiberBorderSide(fill: FiberFill.color(_green), width: 1, style: FiberStrokeStyle.outset),
        ),
        const FiberBorderSides.symmetric(
          vertical: FiberBorderSide(
            fill: FiberFill.gradient(LinearGradient(colors: <Color>[_red, _blue])),
            width: 2,
            style: FiberStrokeStyle.dotted,
            dashPattern: <double>[2, 2],
            dashOffset: 1,
          ),
          horizontal: FiberBorderSide(fill: FiberFill.color(_red), width: 0.5, style: FiberStrokeStyle.groove),
        ),
      ];

      for (final side in sides) {
        // Act
        await pumpSurface(
          tester,
          FiberSurface(
            style: _bordered(side, shape: const FiberRoundedShape(radius: BorderRadius.all(Radius.circular(4)))),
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
      const style = FiberSurfaceStyle(
        border: FiberBorderFacet(
          sides: FiberStates<FiberBorderSides>.all(
            FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(_blue), width: 2)),
          ),
          isPaintedOverContent: true,
          offset: 2,
          rings: <FiberBorderSides>[FiberBorderSides.all(FiberBorderSide(fill: FiberFill.color(_red), width: 1))],
        ),
      );

      // Act
      await pumpSurface(tester, const FiberSurface(style: style, child: content));
      final front = tester
          .widgetList<CustomPaint>(find.descendant(of: find.byType(FiberSurface), matching: find.byType(CustomPaint)))
          .first;

      // Assert
      expect(front.foregroundPainter, isNotNull);
      expect(tester.takeException(), isNull);
    });
  });

  group('shadows', () {
    testWidgets('outer, inner, spread, knocked out and long shadows each draw', (tester) async {
      // Arrange
      const layers = FiberShadowLayers(
        layers: <FiberShadowLayer>[
          FiberShadowLayer(color: _red, blurRadius: 6, spreadRadius: 2, offset: Offset(1, 2)),
          FiberShadowLayer(color: _blue, blurRadius: 3, isInner: true, offset: Offset(0, 1)),
          FiberShadowLayer(color: _blue, spreadRadius: 1, isInner: true),
          FiberShadowLayer(color: _green, isKnockedOut: true, blurRadius: 2),
          FiberShadowLayer(color: _green, longShadow: FiberLongShadow(angleTurns: 0.125, length: 12)),
          FiberShadowLayer(
            fill: FiberFill.gradient(LinearGradient(colors: <Color>[_red, _blue])),
            blurRadius: 4,
            blurStyle: BlurStyle.outer,
            blendMode: BlendMode.multiply,
          ),
        ],
      );
      const style = FiberSurfaceStyle(
        shape: FiberShapeFacet(shape: FiberStates<FiberShape>.all(FiberPillShape())),
        background: FiberBackgroundFacet(fill: FiberStates<FiberFill>.all(FiberFill.color(_red))),
        shadow: FiberShadowFacet(layers: FiberStates<FiberShadowLayers>.all(layers)),
      );

      // Act
      await pumpSurface(tester, const FiberSurface(style: style, child: content));

      // Assert
      expect(tester.takeException(), isNull);
      expect(_painted(tester), paints..path(color: _red));
    });
  });

  group('effects', () {
    testWidgets('a shimmer sweeps while the system allows motion, and pulses when asked', (tester) async {
      // Arrange
      FiberSurfaceStyle style(FiberShimmerMode mode) => FiberSurfaceStyle(
        effects: FiberEffectsFacet(
          shimmer: FiberShimmer(
            baseColor: _red,
            highlightColor: _blue,
            period: const Duration(milliseconds: 400),
            mode: mode,
            isReversed: true,
          ),
        ),
      );

      for (final mode in FiberShimmerMode.values) {
        // Act
        await pumpSurface(tester, FiberSurface(style: style(mode), child: content));
        await tester.pump(const Duration(milliseconds: 100));

        // Assert
        expect(_painted(tester), paints..path(), reason: '$mode');
      }
      await pumpSurface(tester, const SizedBox());
    });

    testWidgets('a transform, a filter, a color change and a mask apply to the surface and its content', (
      tester,
    ) async {
      // Arrange
      const style = FiberSurfaceStyle(
        effects: FiberEffectsFacet(
          transform: FiberStates<FiberTransform>.all(
            FiberTransform(rotationTurns: 0.01, scale: 0.9, translation: FiberOffset(dx: 2, dy: 0), perspective: 0.001),
          ),
          imageFilter: FiberStates<FiberImageFilter>.all(FiberImageFilter.blur(sigmaX: 1, sigmaY: 1)),
          colorAdjust: FiberStates<FiberColorAdjust>.all(FiberColorAdjust(grayscale: 1)),
          mask: FiberStates<FiberMask>.all(
            FiberMask(fill: FiberFill.gradient(LinearGradient(colors: <Color>[_red, Color(0x00000000)]))),
          ),
          clip: Clip.hardEdge,
          opacity: FiberStates<double>.all(0.8),
        ),
        foreground: FiberForegroundFacet(
          color: FiberStates<Color>.all(_red),
          iconColor: FiberStates<Color>.all(_blue),
          iconSize: FiberStates<double>.all(18),
          opacity: FiberStates<double>.all(0.5),
        ),
        typography: FiberTypographyFacet(style: FiberStates<TextStyle>.all(TextStyle(fontSize: 13))),
      );

      // Act
      await pumpSurface(
        tester,
        const FiberSurface(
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
