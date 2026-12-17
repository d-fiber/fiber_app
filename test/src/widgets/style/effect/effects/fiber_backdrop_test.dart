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

import 'package:fiber_app/fiber_app.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberBackdrop with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    const second = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberBackdrop(
        blurSigma: 2,
        tint: FiberFill.none(),
        saturation: 2,
        brightness: 2,
        luminosity: 2,
        noiseOpacity: 2,
        blendMode: BlendMode.multiply,
        isEnabled: false,
        refraction: 2,
        edgeHighlight: 2,
        edgeHighlightAngleTurns: 2,
        dispersion: 2,
        depth: 2,
        isInteractive: false,
        groupId: 'b',
        mergeDistance: 2,
        reducedTransparencyFill: FiberFill.none(),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberBackdrop sets and clears blurSigma alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(blurSigma: () => 2);
    final cleared = first.copyWith(blurSigma: () => null);

    // Assert
    expect(changed.blurSigma, 2);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.blurSigma, isNull);
  });

  test('merge of FiberBackdrop takes blurSigma from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(blurSigma: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blurSigma, 2);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears tint alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(tint: () => const FiberFill.none());
    final cleared = first.copyWith(tint: () => null);

    // Assert
    expect(changed.tint, const FiberFill.none());
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.tint, isNull);
  });

  test('merge of FiberBackdrop takes tint from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(tint: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.tint, const FiberFill.none());
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears saturation alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(saturation: () => 2);
    final cleared = first.copyWith(saturation: () => null);

    // Assert
    expect(changed.saturation, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.saturation, isNull);
  });

  test('merge of FiberBackdrop takes saturation from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(saturation: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.saturation, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears brightness alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(brightness: () => 2);
    final cleared = first.copyWith(brightness: () => null);

    // Assert
    expect(changed.brightness, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.brightness, isNull);
  });

  test('merge of FiberBackdrop takes brightness from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(brightness: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.brightness, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears luminosity alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(luminosity: () => 2);
    final cleared = first.copyWith(luminosity: () => null);

    // Assert
    expect(changed.luminosity, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.luminosity, isNull);
  });

  test('merge of FiberBackdrop takes luminosity from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(luminosity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.luminosity, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears noiseOpacity alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(noiseOpacity: () => 2);
    final cleared = first.copyWith(noiseOpacity: () => null);

    // Assert
    expect(changed.noiseOpacity, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.noiseOpacity, isNull);
  });

  test('merge of FiberBackdrop takes noiseOpacity from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(noiseOpacity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.noiseOpacity, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears blendMode alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(blendMode: () => BlendMode.multiply);
    final cleared = first.copyWith(blendMode: () => null);

    // Assert
    expect(changed.blendMode, BlendMode.multiply);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.blendMode, isNull);
  });

  test('merge of FiberBackdrop takes blendMode from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(blendMode: () => BlendMode.multiply);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blendMode, BlendMode.multiply);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears isEnabled alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(isEnabled: () => false);
    final cleared = first.copyWith(isEnabled: () => null);

    // Assert
    expect(changed.isEnabled, false);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.isEnabled, isNull);
  });

  test('merge of FiberBackdrop takes isEnabled from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(isEnabled: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEnabled, false);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears refraction alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(refraction: () => 2);
    final cleared = first.copyWith(refraction: () => null);

    // Assert
    expect(changed.refraction, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.refraction, isNull);
  });

  test('merge of FiberBackdrop takes refraction from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(refraction: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.refraction, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears edgeHighlight alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(edgeHighlight: () => 2);
    final cleared = first.copyWith(edgeHighlight: () => null);

    // Assert
    expect(changed.edgeHighlight, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.edgeHighlight, isNull);
  });

  test('merge of FiberBackdrop takes edgeHighlight from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(edgeHighlight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.edgeHighlight, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears edgeHighlightAngleTurns alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(edgeHighlightAngleTurns: () => 2);
    final cleared = first.copyWith(edgeHighlightAngleTurns: () => null);

    // Assert
    expect(changed.edgeHighlightAngleTurns, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.edgeHighlightAngleTurns, isNull);
  });

  test('merge of FiberBackdrop takes edgeHighlightAngleTurns from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(edgeHighlightAngleTurns: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.edgeHighlightAngleTurns, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears dispersion alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(dispersion: () => 2);
    final cleared = first.copyWith(dispersion: () => null);

    // Assert
    expect(changed.dispersion, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.dispersion, isNull);
  });

  test('merge of FiberBackdrop takes dispersion from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(dispersion: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dispersion, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears depth alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(depth: () => 2);
    final cleared = first.copyWith(depth: () => null);

    // Assert
    expect(changed.depth, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.depth, isNull);
  });

  test('merge of FiberBackdrop takes depth from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(depth: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.depth, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears isInteractive alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(isInteractive: () => false);
    final cleared = first.copyWith(isInteractive: () => null);

    // Assert
    expect(changed.isInteractive, false);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.isInteractive, isNull);
  });

  test('merge of FiberBackdrop takes isInteractive from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(isInteractive: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isInteractive, false);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears groupId alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(groupId: () => 'b');
    final cleared = first.copyWith(groupId: () => null);

    // Assert
    expect(changed.groupId, 'b');
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.groupId, isNull);
  });

  test('merge of FiberBackdrop takes groupId from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(groupId: () => 'b');

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.groupId, 'b');
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.mergeDistance, first.mergeDistance);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears mergeDistance alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(mergeDistance: () => 2);
    final cleared = first.copyWith(mergeDistance: () => null);

    // Assert
    expect(changed.mergeDistance, 2);
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.reducedTransparencyFill, first.reducedTransparencyFill);
    expect(cleared.mergeDistance, isNull);
  });

  test('merge of FiberBackdrop takes mergeDistance from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(mergeDistance: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mergeDistance, 2);
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.reducedTransparencyFill, first.reducedTransparencyFill);
  });

  test('copyWith of FiberBackdrop sets and clears reducedTransparencyFill alone', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final changed = first.copyWith(reducedTransparencyFill: () => const FiberFill.none());
    final cleared = first.copyWith(reducedTransparencyFill: () => null);

    // Assert
    expect(changed.reducedTransparencyFill, const FiberFill.none());
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.tint, first.tint);
    expect(changed.saturation, first.saturation);
    expect(changed.brightness, first.brightness);
    expect(changed.luminosity, first.luminosity);
    expect(changed.noiseOpacity, first.noiseOpacity);
    expect(changed.blendMode, first.blendMode);
    expect(changed.isEnabled, first.isEnabled);
    expect(changed.refraction, first.refraction);
    expect(changed.edgeHighlight, first.edgeHighlight);
    expect(changed.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(changed.dispersion, first.dispersion);
    expect(changed.depth, first.depth);
    expect(changed.isInteractive, first.isInteractive);
    expect(changed.groupId, first.groupId);
    expect(changed.mergeDistance, first.mergeDistance);
    expect(cleared.reducedTransparencyFill, isNull);
  });

  test('merge of FiberBackdrop takes reducedTransparencyFill from the other when it sets it', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );
    final other = const FiberBackdrop().copyWith(reducedTransparencyFill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.reducedTransparencyFill, const FiberFill.none());
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.tint, first.tint);
    expect(merged.saturation, first.saturation);
    expect(merged.brightness, first.brightness);
    expect(merged.luminosity, first.luminosity);
    expect(merged.noiseOpacity, first.noiseOpacity);
    expect(merged.blendMode, first.blendMode);
    expect(merged.isEnabled, first.isEnabled);
    expect(merged.refraction, first.refraction);
    expect(merged.edgeHighlight, first.edgeHighlight);
    expect(merged.edgeHighlightAngleTurns, first.edgeHighlightAngleTurns);
    expect(merged.dispersion, first.dispersion);
    expect(merged.depth, first.depth);
    expect(merged.isInteractive, first.isInteractive);
    expect(merged.groupId, first.groupId);
    expect(merged.mergeDistance, first.mergeDistance);
  });

  test('merge of FiberBackdrop keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberBackdrop(
      blurSigma: 1,
      tint: FiberFill.color(Color(0xFF000001)),
      saturation: 1,
      brightness: 1,
      luminosity: 1,
      noiseOpacity: 1,
      blendMode: BlendMode.srcOver,
      isEnabled: true,
      refraction: 1,
      edgeHighlight: 1,
      edgeHighlightAngleTurns: 1,
      dispersion: 1,
      depth: 1,
      isInteractive: true,
      groupId: 'a',
      mergeDistance: 1,
      reducedTransparencyFill: FiberFill.color(Color(0xFF000001)),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
