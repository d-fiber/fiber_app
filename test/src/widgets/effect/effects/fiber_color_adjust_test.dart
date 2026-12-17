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
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('two FiberColorAdjust with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    const second = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberColorAdjust(
        brightness: 2,
        contrast: 2,
        saturation: 2,
        hueRotateTurns: 2,
        grayscale: 2,
        sepia: 2,
        invert: 2,
        opacity: 2,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberColorAdjust sets and clears brightness alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(brightness: () => 2);
    final cleared = first.copyWith(brightness: () => null);

    // Assert
    expect(changed.brightness, 2);
    expect(changed.contrast, first.contrast);
    expect(changed.saturation, first.saturation);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.grayscale, first.grayscale);
    expect(changed.sepia, first.sepia);
    expect(changed.invert, first.invert);
    expect(changed.opacity, first.opacity);
    expect(cleared.brightness, isNull);
  });

  test('merge of FiberColorAdjust takes brightness from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(brightness: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.brightness, 2);
    expect(merged.contrast, first.contrast);
    expect(merged.saturation, first.saturation);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.grayscale, first.grayscale);
    expect(merged.sepia, first.sepia);
    expect(merged.invert, first.invert);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears contrast alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(contrast: () => 2);
    final cleared = first.copyWith(contrast: () => null);

    // Assert
    expect(changed.contrast, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.saturation, first.saturation);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.grayscale, first.grayscale);
    expect(changed.sepia, first.sepia);
    expect(changed.invert, first.invert);
    expect(changed.opacity, first.opacity);
    expect(cleared.contrast, isNull);
  });

  test('merge of FiberColorAdjust takes contrast from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(contrast: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.contrast, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.saturation, first.saturation);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.grayscale, first.grayscale);
    expect(merged.sepia, first.sepia);
    expect(merged.invert, first.invert);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears saturation alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(saturation: () => 2);
    final cleared = first.copyWith(saturation: () => null);

    // Assert
    expect(changed.saturation, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.contrast, first.contrast);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.grayscale, first.grayscale);
    expect(changed.sepia, first.sepia);
    expect(changed.invert, first.invert);
    expect(changed.opacity, first.opacity);
    expect(cleared.saturation, isNull);
  });

  test('merge of FiberColorAdjust takes saturation from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(saturation: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.saturation, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.contrast, first.contrast);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.grayscale, first.grayscale);
    expect(merged.sepia, first.sepia);
    expect(merged.invert, first.invert);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears hueRotateTurns alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(hueRotateTurns: () => 2);
    final cleared = first.copyWith(hueRotateTurns: () => null);

    // Assert
    expect(changed.hueRotateTurns, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.contrast, first.contrast);
    expect(changed.saturation, first.saturation);
    expect(changed.grayscale, first.grayscale);
    expect(changed.sepia, first.sepia);
    expect(changed.invert, first.invert);
    expect(changed.opacity, first.opacity);
    expect(cleared.hueRotateTurns, isNull);
  });

  test('merge of FiberColorAdjust takes hueRotateTurns from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(hueRotateTurns: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.hueRotateTurns, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.contrast, first.contrast);
    expect(merged.saturation, first.saturation);
    expect(merged.grayscale, first.grayscale);
    expect(merged.sepia, first.sepia);
    expect(merged.invert, first.invert);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears grayscale alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(grayscale: () => 2);
    final cleared = first.copyWith(grayscale: () => null);

    // Assert
    expect(changed.grayscale, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.contrast, first.contrast);
    expect(changed.saturation, first.saturation);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.sepia, first.sepia);
    expect(changed.invert, first.invert);
    expect(changed.opacity, first.opacity);
    expect(cleared.grayscale, isNull);
  });

  test('merge of FiberColorAdjust takes grayscale from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(grayscale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.grayscale, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.contrast, first.contrast);
    expect(merged.saturation, first.saturation);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.sepia, first.sepia);
    expect(merged.invert, first.invert);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears sepia alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(sepia: () => 2);
    final cleared = first.copyWith(sepia: () => null);

    // Assert
    expect(changed.sepia, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.contrast, first.contrast);
    expect(changed.saturation, first.saturation);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.grayscale, first.grayscale);
    expect(changed.invert, first.invert);
    expect(changed.opacity, first.opacity);
    expect(cleared.sepia, isNull);
  });

  test('merge of FiberColorAdjust takes sepia from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(sepia: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sepia, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.contrast, first.contrast);
    expect(merged.saturation, first.saturation);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.grayscale, first.grayscale);
    expect(merged.invert, first.invert);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears invert alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(invert: () => 2);
    final cleared = first.copyWith(invert: () => null);

    // Assert
    expect(changed.invert, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.contrast, first.contrast);
    expect(changed.saturation, first.saturation);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.grayscale, first.grayscale);
    expect(changed.sepia, first.sepia);
    expect(changed.opacity, first.opacity);
    expect(cleared.invert, isNull);
  });

  test('merge of FiberColorAdjust takes invert from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(invert: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.invert, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.contrast, first.contrast);
    expect(merged.saturation, first.saturation);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.grayscale, first.grayscale);
    expect(merged.sepia, first.sepia);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberColorAdjust sets and clears opacity alone', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final changed = first.copyWith(opacity: () => 2);
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, 2);
    expect(changed.brightness, first.brightness);
    expect(changed.contrast, first.contrast);
    expect(changed.saturation, first.saturation);
    expect(changed.hueRotateTurns, first.hueRotateTurns);
    expect(changed.grayscale, first.grayscale);
    expect(changed.sepia, first.sepia);
    expect(changed.invert, first.invert);
    expect(cleared.opacity, isNull);
  });

  test('merge of FiberColorAdjust takes opacity from the other when it sets it', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );
    final other = const FiberColorAdjust().copyWith(opacity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.opacity, 2);
    expect(merged.brightness, first.brightness);
    expect(merged.contrast, first.contrast);
    expect(merged.saturation, first.saturation);
    expect(merged.hueRotateTurns, first.hueRotateTurns);
    expect(merged.grayscale, first.grayscale);
    expect(merged.sepia, first.sepia);
    expect(merged.invert, first.invert);
  });

  test('merge of FiberColorAdjust keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberColorAdjust(
      brightness: 1,
      contrast: 1,
      saturation: 1,
      hueRotateTurns: 1,
      grayscale: 1,
      sepia: 1,
      invert: 1,
      opacity: 1,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
