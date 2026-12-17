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
  test('two Transformation with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    const second = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const Transformation(
        scale: 2,
        scaleX: 2,
        scaleY: 2,
        rotationTurns: 2,
        rotationX: 2,
        rotationY: 2,
        skewX: 2,
        skewY: 2,
        translation: AdaptiveOffset(dx: 2, dy: 2),
        translationZ: 2,
        perspective: 2,
        origin: Alignment.topLeft,
        isHitTestTransformed: false,
        isBackfaceVisible: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of Transformation sets and clears scale alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(scale: () => 2);
    final cleared = first.copyWith(scale: () => null);

    // Assert
    expect(changed.scale, 2);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.scale, isNull);
  });

  test('merge of Transformation takes scale from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(scale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scale, 2);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears scaleX alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(scaleX: () => 2);
    final cleared = first.copyWith(scaleX: () => null);

    // Assert
    expect(changed.scaleX, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.scaleX, isNull);
  });

  test('merge of Transformation takes scaleX from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(scaleX: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scaleX, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears scaleY alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(scaleY: () => 2);
    final cleared = first.copyWith(scaleY: () => null);

    // Assert
    expect(changed.scaleY, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.scaleY, isNull);
  });

  test('merge of Transformation takes scaleY from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(scaleY: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scaleY, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears rotationTurns alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(rotationTurns: () => 2);
    final cleared = first.copyWith(rotationTurns: () => null);

    // Assert
    expect(changed.rotationTurns, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.rotationTurns, isNull);
  });

  test('merge of Transformation takes rotationTurns from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(rotationTurns: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rotationTurns, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears rotationX alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(rotationX: () => 2);
    final cleared = first.copyWith(rotationX: () => null);

    // Assert
    expect(changed.rotationX, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.rotationX, isNull);
  });

  test('merge of Transformation takes rotationX from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(rotationX: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rotationX, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears rotationY alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(rotationY: () => 2);
    final cleared = first.copyWith(rotationY: () => null);

    // Assert
    expect(changed.rotationY, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.rotationY, isNull);
  });

  test('merge of Transformation takes rotationY from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(rotationY: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rotationY, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears skewX alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(skewX: () => 2);
    final cleared = first.copyWith(skewX: () => null);

    // Assert
    expect(changed.skewX, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.skewX, isNull);
  });

  test('merge of Transformation takes skewX from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(skewX: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.skewX, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears skewY alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(skewY: () => 2);
    final cleared = first.copyWith(skewY: () => null);

    // Assert
    expect(changed.skewY, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.skewY, isNull);
  });

  test('merge of Transformation takes skewY from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(skewY: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.skewY, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears translation alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(translation: () => const AdaptiveOffset(dx: 2, dy: 2));
    final cleared = first.copyWith(translation: () => null);

    // Assert
    expect(changed.translation, const AdaptiveOffset(dx: 2, dy: 2));
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.translation, isNull);
  });

  test('merge of Transformation takes translation from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(translation: () => const AdaptiveOffset(dx: 2, dy: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.translation, const AdaptiveOffset(dx: 2, dy: 2));
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears translationZ alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(translationZ: () => 2);
    final cleared = first.copyWith(translationZ: () => null);

    // Assert
    expect(changed.translationZ, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.translationZ, isNull);
  });

  test('merge of Transformation takes translationZ from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(translationZ: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.translationZ, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears perspective alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(perspective: () => 2);
    final cleared = first.copyWith(perspective: () => null);

    // Assert
    expect(changed.perspective, 2);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.perspective, isNull);
  });

  test('merge of Transformation takes perspective from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(perspective: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.perspective, 2);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears origin alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(origin: () => Alignment.topLeft);
    final cleared = first.copyWith(origin: () => null);

    // Assert
    expect(changed.origin, Alignment.topLeft);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.origin, isNull);
  });

  test('merge of Transformation takes origin from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(origin: () => Alignment.topLeft);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.origin, Alignment.topLeft);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears isHitTestTransformed alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(isHitTestTransformed: () => false);
    final cleared = first.copyWith(isHitTestTransformed: () => null);

    // Assert
    expect(changed.isHitTestTransformed, false);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isBackfaceVisible, first.isBackfaceVisible);
    expect(cleared.isHitTestTransformed, isNull);
  });

  test('merge of Transformation takes isHitTestTransformed from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(isHitTestTransformed: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHitTestTransformed, false);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isBackfaceVisible, first.isBackfaceVisible);
  });

  test('copyWith of Transformation sets and clears isBackfaceVisible alone', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final changed = first.copyWith(isBackfaceVisible: () => false);
    final cleared = first.copyWith(isBackfaceVisible: () => null);

    // Assert
    expect(changed.isBackfaceVisible, false);
    expect(changed.scale, first.scale);
    expect(changed.scaleX, first.scaleX);
    expect(changed.scaleY, first.scaleY);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(changed.rotationX, first.rotationX);
    expect(changed.rotationY, first.rotationY);
    expect(changed.skewX, first.skewX);
    expect(changed.skewY, first.skewY);
    expect(changed.translation, first.translation);
    expect(changed.translationZ, first.translationZ);
    expect(changed.perspective, first.perspective);
    expect(changed.origin, first.origin);
    expect(changed.isHitTestTransformed, first.isHitTestTransformed);
    expect(cleared.isBackfaceVisible, isNull);
  });

  test('merge of Transformation takes isBackfaceVisible from the other when it sets it', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );
    final other = const Transformation().copyWith(isBackfaceVisible: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isBackfaceVisible, false);
    expect(merged.scale, first.scale);
    expect(merged.scaleX, first.scaleX);
    expect(merged.scaleY, first.scaleY);
    expect(merged.rotationTurns, first.rotationTurns);
    expect(merged.rotationX, first.rotationX);
    expect(merged.rotationY, first.rotationY);
    expect(merged.skewX, first.skewX);
    expect(merged.skewY, first.skewY);
    expect(merged.translation, first.translation);
    expect(merged.translationZ, first.translationZ);
    expect(merged.perspective, first.perspective);
    expect(merged.origin, first.origin);
    expect(merged.isHitTestTransformed, first.isHitTestTransformed);
  });

  test('merge of Transformation keeps every value when the other is null or sets none', () {
    // Arrange
    const first = Transformation(
      scale: 1,
      scaleX: 1,
      scaleY: 1,
      rotationTurns: 1,
      rotationX: 1,
      rotationY: 1,
      skewX: 1,
      skewY: 1,
      translation: AdaptiveOffset(dx: 1, dy: 1),
      translationZ: 1,
      perspective: 1,
      origin: Alignment.center,
      isHitTestTransformed: true,
      isBackfaceVisible: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
