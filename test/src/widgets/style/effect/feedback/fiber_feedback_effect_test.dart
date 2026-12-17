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
  test('two FiberOverlayFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberOverlayFeedback(color: FiberStateValues<Color>.all(Color(0xFF000001)));

    // Act
    const second = FiberOverlayFeedback(color: FiberStateValues<Color>.all(Color(0xFF000001)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberOverlayFeedback(color: FiberStateValues<Color>.all(Color(0xFF000002))), isNot(first));
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberOverlayFeedback sets and clears color alone', () {
    // Arrange
    const first = FiberOverlayFeedback(color: FiberStateValues<Color>.all(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(color: () => const FiberStateValues<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const FiberStateValues<Color>.all(Color(0xFF000002)));

    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberRippleFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberRippleFeedback(
        color: Color(0xFF000002),
        highlightColor: Color(0xFF000002),
        radius: 2,
        isBounded: false,
        isCentered: false,
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberRippleFeedback sets and clears color alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.motion, first.motion);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberRippleFeedback sets and clears highlightColor alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(highlightColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(highlightColor: () => null);

    // Assert
    expect(changed.highlightColor, const Color(0xFF000002));
    expect(changed.color, first.color);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.motion, first.motion);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.highlightColor, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberRippleFeedback sets and clears radius alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(radius: () => 2);
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, 2);
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.motion, first.motion);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.radius, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberRippleFeedback sets and clears isBounded alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(isBounded: () => false);
    final cleared = first.copyWith(isBounded: () => null);

    // Assert
    expect(changed.isBounded, false);
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isCentered, first.isCentered);
    expect(changed.motion, first.motion);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.isBounded, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberRippleFeedback sets and clears isCentered alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(isCentered: () => false);
    final cleared = first.copyWith(isCentered: () => null);

    // Assert
    expect(changed.isCentered, false);
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.motion, first.motion);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.isCentered, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberRippleFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberRippleFeedback sets and clears fadeMotion alone', () {
    // Arrange
    const first = FiberRippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(
      fadeMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(fadeMotion: () => null);

    // Assert
    expect(changed.fadeMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.motion, first.motion);
    expect(cleared.fadeMotion, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberHighlightFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberHighlightFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Act
    const second = FiberHighlightFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberHighlightFeedback(
        color: Color(0xFF000002),
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
        minDuration: Duration(milliseconds: 200),
      ),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberHighlightFeedback sets and clears color alone', () {
    // Arrange
    const first = FiberHighlightFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.motion, first.motion);
    expect(changed.minDuration, first.minDuration);
    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberHighlightFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberHighlightFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.minDuration, first.minDuration);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberHighlightFeedback sets and clears minDuration alone', () {
    // Arrange
    const first = FiberHighlightFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Act
    final changed = first.copyWith(minDuration: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(minDuration: () => null);

    // Assert
    expect(changed.minDuration, const Duration(milliseconds: 200));
    expect(changed.color, first.color);
    expect(changed.motion, first.motion);
    expect(cleared.minDuration, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberScaleFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberScaleFeedback(scale: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = FiberScaleFeedback(scale: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberScaleFeedback(scale: 2, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberScaleFeedback sets and clears scale alone', () {
    // Arrange
    const first = FiberScaleFeedback(scale: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(scale: () => 2);
    final cleared = first.copyWith(scale: () => null);

    // Assert
    expect(changed.scale, 2);
    expect(changed.motion, first.motion);
    expect(cleared.scale, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberScaleFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberScaleFeedback(scale: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.scale, first.scale);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberOpacityFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberOpacityFeedback(
      opacity: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = FiberOpacityFeedback(
      opacity: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberOpacityFeedback(opacity: 2, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberOpacityFeedback sets and clears opacity alone', () {
    // Arrange
    const first = FiberOpacityFeedback(
      opacity: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(opacity: () => 2);
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, 2);
    expect(changed.motion, first.motion);
    expect(cleared.opacity, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberOpacityFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberOpacityFeedback(
      opacity: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.opacity, first.opacity);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberSparkleFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSparkleFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = FiberSparkleFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSparkleFeedback(
        color: Color(0xFF000002),
        motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberSparkleFeedback sets and clears color alone', () {
    // Arrange
    const first = FiberSparkleFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.motion, first.motion);
    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberSparkleFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberSparkleFeedback(
      color: Color(0xFF000001),
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberPointerGlowFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberPointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Act
    const second = FiberPointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberPointerGlowFeedback(color: Color(0xFF000002), radius: 2), isNot(first));
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberPointerGlowFeedback sets and clears color alone', () {
    // Arrange
    const first = FiberPointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.radius, first.radius);
    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberPointerGlowFeedback sets and clears radius alone', () {
    // Arrange
    const first = FiberPointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Act
    final changed = first.copyWith(radius: () => 2);
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, 2);
    expect(changed.color, first.color);
    expect(cleared.radius, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberTiltFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberTiltFeedback(
      maxAngleTurns: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = FiberTiltFeedback(
      maxAngleTurns: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberTiltFeedback(maxAngleTurns: 2, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberTiltFeedback sets and clears maxAngleTurns alone', () {
    // Arrange
    const first = FiberTiltFeedback(
      maxAngleTurns: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(maxAngleTurns: () => 2);
    final cleared = first.copyWith(maxAngleTurns: () => null);

    // Assert
    expect(changed.maxAngleTurns, 2);
    expect(changed.motion, first.motion);
    expect(cleared.maxAngleTurns, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberTiltFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberTiltFeedback(
      maxAngleTurns: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.maxAngleTurns, first.maxAngleTurns);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberSquishFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSquishFeedback(amount: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = FiberSquishFeedback(
      amount: 1,
      motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSquishFeedback(amount: 2, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FiberFeedbackEffect>());
  });

  test('copyWith of FiberSquishFeedback sets and clears amount alone', () {
    // Arrange
    const first = FiberSquishFeedback(amount: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(amount: () => 2);
    final cleared = first.copyWith(amount: () => null);

    // Assert
    expect(changed.amount, 2);
    expect(changed.motion, first.motion);
    expect(cleared.amount, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberSquishFeedback sets and clears motion alone', () {
    // Arrange
    const first = FiberSquishFeedback(amount: 1, motion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(motion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.amount, first.amount);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });
}
