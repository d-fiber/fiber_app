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

import 'package:fiber_app/mobile.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const red = Color(0xFFFF0000);
  const blue = Color(0xFF0000FF);

  group('ColorAdjust', () {
    test('with no value it changes nothing', () {
      // Arrange
      const adjust = ColorAdjust.identity;

      // Act
      final matrix = adjust.toMatrix();

      // Assert
      expect(adjust.isIdentity, isTrue);
      expect(matrix, <double>[1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0]);
      expect(adjust.toColorFilter(), ColorFilter.matrix(matrix));
    });

    test('each change gives the matrix of the filter of CSS', () {
      // Arrange
      const brightness = ColorAdjust(brightness: 0.5);
      const contrast = ColorAdjust(contrast: 0);
      const grey = ColorAdjust(grayscale: 1);
      const saturated = ColorAdjust(saturation: 1);
      const inverted = ColorAdjust(invert: 1);
      const faded = ColorAdjust(opacity: 0.5);
      const hue = ColorAdjust(hueRotateTurns: 0);
      const sepia = ColorAdjust(sepia: 0);

      // Act
      final greyMatrix = grey.toMatrix();

      // Assert
      expect(brightness.toMatrix()[0], 0.5);
      expect(contrast.toMatrix()[4], closeTo(127.5, 1e-9));
      expect(greyMatrix[0], closeTo(0.213, 1e-9));
      expect(greyMatrix[1], closeTo(0.715, 1e-9));
      expect(saturated.toMatrix()[0], closeTo(1, 1e-9));
      expect(inverted.toMatrix()[0], -1);
      expect(inverted.toMatrix()[4], 255);
      expect(faded.toMatrix()[18], 0.5);
      expect(hue.toMatrix()[0], closeTo(1, 1e-9));
      expect(sepia.toMatrix()[0], closeTo(1, 1e-9));
      expect(grey.isIdentity, isFalse);
    });

    test('changes apply in the order of the fields', () {
      // Arrange
      const adjust = ColorAdjust(brightness: 2, opacity: 0.5, sepia: 1, hueRotateTurns: 0.5);

      // Act
      final matrix = adjust.toMatrix();

      // Assert
      expect(matrix, hasLength(20));
      expect(matrix[18], 0.5);
      expect(matrix[19], 0);
    });

    test('two changes blend, a value left out blending from no change', () {
      // Arrange
      const from = ColorAdjust();
      const to = ColorAdjust(grayscale: 1, brightness: 0.5);

      // Act
      final between = ColorAdjust.lerp(a: from, b: to, t: 0.5);

      // Assert
      expect(between.grayscale, 0.5);
      expect(between.brightness, 0.75);
      expect(between.contrast, isNull);
    });
  });

  group('AdaptiveOffset', () {
    test('a plain offset moves by logical pixels whatever the direction', () {
      // Arrange
      const offset = AdaptiveOffset(dx: 4, dy: 2);

      // Act
      final rtl = offset.resolve(size: const Size(100, 50), textDirection: TextDirection.rtl);

      // Assert
      expect(rtl, const Offset(4, 2));
    });

    test('a directional and fractional offset moves by a share of the size toward the end', () {
      // Arrange
      const offset = AdaptiveOffset(dx: 0.5, dy: 1, isFractional: true, isDirectional: true);

      // Act
      final ltr = offset.resolve(size: const Size(100, 50), textDirection: TextDirection.ltr);
      final rtl = offset.resolve(size: const Size(100, 50), textDirection: TextDirection.rtl);

      // Assert
      expect(ltr, const Offset(50, 50));
      expect(rtl, const Offset(-50, 50));
    });

    test('two offsets blend', () {
      // Arrange
      const to = AdaptiveOffset(dx: 10, dy: 20, isFractional: true);

      // Act
      final early = AdaptiveOffset.lerp(a: AdaptiveOffset.zero, b: to, t: 0.25);
      final late = AdaptiveOffset.lerp(a: AdaptiveOffset.zero, b: to, t: 0.75);

      // Assert
      expect(early, const AdaptiveOffset(dx: 2.5, dy: 5));
      expect(late, const AdaptiveOffset(dx: 7.5, dy: 15, isFractional: true));
    });
  });

  group('Transformation', () {
    test('no change gives the identity matrix', () {
      // Arrange
      const transform = Transformation.identity;

      // Act
      final matrix = transform.toMatrix(size: const Size(100, 100), textDirection: TextDirection.ltr);

      // Assert
      expect(matrix, Matrix4.identity());
    });

    test('a scale grows the widget around its origin, and a move follows the reading direction', () {
      // Arrange
      const transform = Transformation(
        scale: 2,
        origin: Alignment.topLeft,
        translation: AdaptiveOffset(dx: 10, dy: 0, isDirectional: true),
      );

      // Act
      final ltr = transform.toMatrix(size: const Size(100, 100), textDirection: TextDirection.ltr);
      final rtl = transform.toMatrix(size: const Size(100, 100), textDirection: TextDirection.rtl);

      // Assert
      expect(MatrixUtils.transformPoint(ltr, const Offset(10, 10)), const Offset(30, 20));
      expect(MatrixUtils.transformPoint(rtl, Offset.zero), const Offset(-10, 0));
    });

    test('a half turn around the axis down shows the back, which a flat turn does not', () {
      // Arrange
      const flipped = Transformation(rotationY: 0.5, perspective: 0.001);
      const turned = Transformation(rotationTurns: 0.5, skewX: 0.01, skewY: 0.01, translationZ: 2, rotationX: 0);

      // Act
      final flippedMatrix = flipped.toMatrix(size: const Size(10, 10), textDirection: TextDirection.ltr);
      final turnedMatrix = turned.toMatrix(size: const Size(10, 10), textDirection: TextDirection.ltr);

      // Assert
      expect(Transformation.isBackfaceShown(flippedMatrix), isTrue);
      expect(Transformation.isBackfaceShown(turnedMatrix), isFalse);
    });

    test('two changes blend, a value left out blending from no change', () {
      // Arrange
      const from = Transformation(isHitTestTransformed: false);
      const to = Transformation(
        scale: 0.5,
        rotationTurns: 1,
        translation: AdaptiveOffset(dx: 10, dy: 0),
        origin: Alignment.topLeft,
        isBackfaceVisible: false,
      );

      // Act
      final early = Transformation.lerp(a: from, b: to, t: 0.25);
      final late = Transformation.lerp(a: from, b: to, t: 0.75);
      final none = Transformation.lerp(a: from, b: from, t: 0.5);

      // Assert
      expect(early.scale, 0.875);
      expect(early.rotationTurns, 0.25);
      expect(early.translation, const AdaptiveOffset(dx: 2.5, dy: 0));
      expect(early.isHitTestTransformed, isFalse);
      expect(late.isBackfaceVisible, isFalse);
      expect(none.translation, isNull);
      expect(none.scale, isNull);
    });
  });

  group('ShadowLayer and ShadowLayers', () {
    test('a layer gives the box shadow Flutter draws, see-through with nothing set', () {
      // Arrange
      const layer = ShadowLayer(color: red, offset: Offset(0, 2), blurRadius: 4, spreadRadius: 1);

      // Act
      final shadow = layer.toBoxShadow();
      final empty = const ShadowLayer().toBoxShadow();

      // Assert
      expect(shadow, const BoxShadow(color: red, offset: Offset(0, 2), blurRadius: 4, spreadRadius: 1));
      expect(empty.color, const Color(0x00000000));
    });

    test('two layers blend, their fills too when both have one', () {
      // Arrange
      const from = ShadowLayer(color: red, fill: Fill.color(red), blurRadius: 0, isInner: true);
      const to = ShadowLayer(color: blue, fill: Fill.color(blue), blurRadius: 8);
      const noFill = ShadowLayer(longShadow: LongShadow(angleTurns: 0, length: 4));

      // Act
      final between = ShadowLayer.lerp(a: from, b: to, t: 0.5);
      final swapped = ShadowLayer.lerp(a: from, b: noFill, t: 0.75);

      // Assert
      expect(between.blurRadius, 4);
      expect(between.fill, Fill.color(Color.lerp(red, blue, 0.5)!));
      expect(between.isInner, isNull);
      expect(swapped.fill, isNull);
      expect(swapped.longShadow, noFill.longShadow);
    });

    test('an elevation becomes two shadows that grow with it, and none at zero', () {
      // Arrange
      const raised = ShadowLayers(elevation: 4, elevationColor: red);

      // Act
      final layers = raised.resolvedLayers;

      // Assert
      expect(layers, hasLength(2));
      expect(layers.first.offset, const Offset(0, 2));
      expect(const ShadowLayers(elevation: 0).resolvedLayers, isEmpty);
      expect(const ShadowLayers().resolvedLayers, isEmpty);
      expect(const ShadowLayers(elevation: 1).resolvedLayers.first.color!.a, closeTo(0.2, 1e-6));
    });

    test('outer and inner layers are told apart, and a shadow with no match fades', () {
      // Arrange
      const layers = ShadowLayers(
        layers: <ShadowLayer>[
          ShadowLayer(color: red),
          ShadowLayer(color: blue, isInner: true),
        ],
      );
      const single = ShadowLayers(layers: <ShadowLayer>[ShadowLayer(blurRadius: 2)]);

      // Act
      final grown = ShadowLayers.lerp(a: single, b: layers, t: 0.5);
      final shrunk = ShadowLayers.lerp(a: layers, b: single, t: 0.5);

      // Assert
      expect(layers.outerLayers, <ShadowLayer>[const ShadowLayer(color: red)]);
      expect(layers.innerLayers, <ShadowLayer>[const ShadowLayer(color: blue, isInner: true)]);
      expect(grown.layers, hasLength(2));
      expect(grown.layers![1].color!.a, closeTo(0.5, 1e-6));
      expect(shrunk.layers, hasLength(2));
    });
  });

  group('StrokeSide and StrokeSides', () {
    test('a side draws a line only with a width or as a hairline, a style and a visible fill', () {
      // Arrange
      const fill = Fill.color(red);

      // Act
      final visible = <bool>[
        const StrokeSide(fill: fill, width: 1).isVisible,
        const StrokeSide(fill: fill, isHairline: true).isVisible,
        const StrokeSide(fill: fill).isVisible,
        const StrokeSide(fill: fill, width: 1, style: StrokeStyle.none).isVisible,
        const StrokeSide(width: 1).isVisible,
      ];

      // Assert
      expect(visible, <bool>[true, true, false, false, false]);
    });

    test('two sides blend, and a missing side grows from no width', () {
      // Arrange
      const from = StrokeSide(fill: Fill.color(red), width: 2, dashOffset: 0, miterLimit: 4, style: StrokeStyle.dashed);
      const to = StrokeSide(fill: Fill.color(blue), width: 4, dashOffset: 10, miterLimit: 8);

      // Act
      final between = StrokeSide.lerp(a: from, b: to, t: 0.5)!;
      final growing = StrokeSide.lerp(a: null, b: to, t: 0.5)!;
      final shrinking = StrokeSide.lerp(a: from, b: null, t: 0.25)!;

      // Assert
      expect(between.width, 3);
      expect(between.dashOffset, 5);
      expect(between.miterLimit, 6);
      expect(between.style, isNull);
      expect(growing.width, 2);
      expect(shrinking.width, 1.5);
      expect(shrinking.style, StrokeStyle.dashed);
      expect(StrokeSide.lerp(a: null, b: null, t: 0.5), isNull);
    });

    test('the four sides are built all alike or two by two, and blend side by side', () {
      // Arrange
      const side = StrokeSide(width: 1);
      const other = StrokeSide(width: 3);

      // Act
      const all = StrokeSides.all(side);
      const symmetric = StrokeSides.symmetric(vertical: side, horizontal: other);
      final between = StrokeSides.lerp(a: all, b: const StrokeSides.all(other), t: 0.5);

      // Assert
      expect(all.isUniform, isTrue);
      expect(symmetric.isUniform, isFalse);
      expect(symmetric.start, other);
      expect(between.top!.width, 2);
      expect(between.isUniform, isTrue);
    });
  });

  group('Backdrop', () {
    test('two glasses blend, their tints too when both have one', () {
      // Arrange
      const from = Backdrop(blurSigma: 0, tint: Fill.color(red), groupId: 'a', isInteractive: true);
      const to = Backdrop(blurSigma: 20, tint: Fill.color(blue), refraction: 1, groupId: 'b');

      // Act
      final early = Backdrop.lerp(a: from, b: to, t: 0.25);
      final late = Backdrop.lerp(a: from, b: const Backdrop(blurSigma: 20), t: 0.75);

      // Assert
      expect(early.blurSigma, 5);
      expect(early.tint, Fill.color(Color.lerp(red, blue, 0.25)!));
      expect(early.groupId, 'a');
      expect(early.isInteractive, isTrue);
      expect(early.refraction, 0.25);
      expect(late.tint, isNull);
    });
  });

  group('the other values', () {
    test('a haptic pattern lasts until its last beat, and an empty one not at all', () {
      // Arrange
      const pattern = HapticPattern(<HapticEvent>[
        HapticEvent(time: Duration(milliseconds: 90), kind: HapticKind.heavy),
        HapticEvent(time: Duration.zero, kind: HapticKind.light),
      ]);

      // Act
      final duration = pattern.duration;

      // Assert
      expect(duration, const Duration(milliseconds: 90));
      expect(const HapticPattern(<HapticEvent>[]).duration, Duration.zero);
    });

    test('a sound is one of the system or a file of the app', () {
      // Arrange
      const system = SoundRef.system(SystemSoundKind.tick);
      const asset = SoundRef.asset('assets/pop.wav');

      // Act
      final sound = (system as SystemSoundRef).sound;
      final path = (asset as AssetSoundRef).path;

      // Assert
      expect(sound, SystemSoundKind.tick);
      expect(path, 'assets/pop.wav');
      expect(system, isNot(const SoundRef.system(SystemSoundKind.click)));
    });

    test('every haptic kind plays a vibration Flutter has, and every system sound plays', () async {
      // Arrange
      final calls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          calls.add(call);
          return null;
        },
      );
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );

      // Act
      for (final kind in HapticKind.values) {
        await kind.play();
      }
      for (final sound in SystemSoundKind.values) {
        await sound.play();
      }

      // Assert
      expect(calls, hasLength(HapticKind.values.length + SystemSoundKind.values.length));
      expect(calls.first.arguments, 'HapticFeedbackType.lightImpact');
      expect(calls.last.arguments, 'SystemSoundType.alert');
    });

    test('the roles, the keys and the corners carry what Flutter reads', () {
      // Arrange
      const roles = SemanticRole.values;

      // Act
      final buttons = roles.where((role) => role.isButton);

      // Assert
      expect(buttons, <SemanticRole>[SemanticRole.button]);
      expect(SemanticRole.navigation.semanticsRole, SemanticsRole.navigation);
      expect(SemanticRole.keyboardKey.isKeyboardKey, isTrue);
      expect(SemanticRole.radio.isInMutuallyExclusiveGroup, isTrue);
      expect(ActivationKey.gameButtonA.activator, const SingleActivator(LogicalKeyboardKey.gameButtonA));
      expect(Corner.square, const Corner(kind: CornerKind.square));
    });
  });
}
