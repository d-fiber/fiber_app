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
  test('two OverlayFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = OverlayFeedback(color: StateValues<Color>.all(Color(0xFF000001)));

    // Act
    const second = OverlayFeedback(color: StateValues<Color>.all(Color(0xFF000001)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const OverlayFeedback(color: StateValues<Color>.all(Color(0xFF000002))), isNot(first));
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of OverlayFeedback sets and clears color alone', () {
    // Arrange
    const first = OverlayFeedback(color: StateValues<Color>.all(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(color: () => const StateValues<Color>.all(Color(0xFF000002)));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const StateValues<Color>.all(Color(0xFF000002)));

    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('two RippleFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const RippleFeedback(
        color: Color(0xFF000002),
        highlightColor: Color(0xFF000002),
        radius: 2,
        isBounded: false,
        isCentered: false,
        motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of RippleFeedback sets and clears color alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of RippleFeedback sets and clears highlightColor alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of RippleFeedback sets and clears radius alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of RippleFeedback sets and clears isBounded alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of RippleFeedback sets and clears isCentered alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of RippleFeedback sets and clears motion alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.fadeMotion, first.fadeMotion);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of RippleFeedback sets and clears fadeMotion alone', () {
    // Arrange
    const first = RippleFeedback(
      color: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      radius: 1,
      isBounded: true,
      isCentered: true,
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      fadeMotion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(fadeMotion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(fadeMotion: () => null);

    // Assert
    expect(changed.fadeMotion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.radius, first.radius);
    expect(changed.isBounded, first.isBounded);
    expect(changed.isCentered, first.isCentered);
    expect(changed.motion, first.motion);
    expect(cleared.fadeMotion, isNull);
    expect(first.copyWith(), first);
  });

  test('two HighlightFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = HighlightFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Act
    const second = HighlightFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const HighlightFeedback(
        color: Color(0xFF000002),
        motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
        minDuration: Duration(milliseconds: 200),
      ),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of HighlightFeedback sets and clears color alone', () {
    // Arrange
    const first = HighlightFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of HighlightFeedback sets and clears motion alone', () {
    // Arrange
    const first = HighlightFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
      minDuration: Duration(milliseconds: 100),
    );

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(changed.minDuration, first.minDuration);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of HighlightFeedback sets and clears minDuration alone', () {
    // Arrange
    const first = HighlightFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('two ScaleFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = ScaleFeedback(scale: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = ScaleFeedback(scale: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const ScaleFeedback(scale: 2, motion: MotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of ScaleFeedback sets and clears scale alone', () {
    // Arrange
    const first = ScaleFeedback(scale: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(scale: () => 2);
    final cleared = first.copyWith(scale: () => null);

    // Assert
    expect(changed.scale, 2);
    expect(changed.motion, first.motion);
    expect(cleared.scale, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of ScaleFeedback sets and clears motion alone', () {
    // Arrange
    const first = ScaleFeedback(scale: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.scale, first.scale);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two OpacityFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = OpacityFeedback(opacity: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = OpacityFeedback(opacity: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const OpacityFeedback(opacity: 2, motion: MotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of OpacityFeedback sets and clears opacity alone', () {
    // Arrange
    const first = OpacityFeedback(opacity: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(opacity: () => 2);
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, 2);
    expect(changed.motion, first.motion);
    expect(cleared.opacity, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of OpacityFeedback sets and clears motion alone', () {
    // Arrange
    const first = OpacityFeedback(opacity: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.opacity, first.opacity);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two SparkleFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = SparkleFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    const second = SparkleFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const SparkleFeedback(
        color: Color(0xFF000002),
        motion: MotionSpec.timing(duration: Duration(milliseconds: 200)),
      ),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of SparkleFeedback sets and clears color alone', () {
    // Arrange
    const first = SparkleFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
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

  test('copyWith of SparkleFeedback sets and clears motion alone', () {
    // Arrange
    const first = SparkleFeedback(
      color: Color(0xFF000001),
      motion: MotionSpec.timing(duration: Duration(milliseconds: 100)),
    );

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.color, first.color);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two PointerGlowFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = PointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Act
    const second = PointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const PointerGlowFeedback(color: Color(0xFF000002), radius: 2), isNot(first));
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of PointerGlowFeedback sets and clears color alone', () {
    // Arrange
    const first = PointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.radius, first.radius);
    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of PointerGlowFeedback sets and clears radius alone', () {
    // Arrange
    const first = PointerGlowFeedback(color: Color(0xFF000001), radius: 1);

    // Act
    final changed = first.copyWith(radius: () => 2);
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, 2);
    expect(changed.color, first.color);
    expect(cleared.radius, isNull);
    expect(first.copyWith(), first);
  });

  test('two TiltFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = TiltFeedback(maxAngleTurns: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = TiltFeedback(maxAngleTurns: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const TiltFeedback(maxAngleTurns: 2, motion: MotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of TiltFeedback sets and clears maxAngleTurns alone', () {
    // Arrange
    const first = TiltFeedback(maxAngleTurns: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(maxAngleTurns: () => 2);
    final cleared = first.copyWith(maxAngleTurns: () => null);

    // Assert
    expect(changed.maxAngleTurns, 2);
    expect(changed.motion, first.motion);
    expect(cleared.maxAngleTurns, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of TiltFeedback sets and clears motion alone', () {
    // Arrange
    const first = TiltFeedback(maxAngleTurns: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.maxAngleTurns, first.maxAngleTurns);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });

  test('two SquishFeedback with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = SquishFeedback(amount: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = SquishFeedback(amount: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const SquishFeedback(amount: 2, motion: MotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FeedbackEffect>());
  });

  test('copyWith of SquishFeedback sets and clears amount alone', () {
    // Arrange
    const first = SquishFeedback(amount: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(amount: () => 2);
    final cleared = first.copyWith(amount: () => null);

    // Assert
    expect(changed.amount, 2);
    expect(changed.motion, first.motion);
    expect(cleared.amount, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of SquishFeedback sets and clears motion alone', () {
    // Arrange
    const first = SquishFeedback(amount: 1, motion: MotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(motion: () => const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    final cleared = first.copyWith(motion: () => null);

    // Assert
    expect(changed.motion, const MotionSpec.timing(duration: Duration(milliseconds: 200)));
    expect(changed.amount, first.amount);
    expect(cleared.motion, isNull);
    expect(first.copyWith(), first);
  });
}
