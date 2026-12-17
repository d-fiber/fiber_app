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
  test('every FiberNoPlaceholder is the same', () {
    // Arrange
    const first = FiberNoPlaceholder();

    // Act
    const second = FiberNoPlaceholder();

    // Assert
    expect(first, second);
    expect(first.hashCode, second.hashCode);
    expect(first, isA<FiberImagePlaceholder>());
  });

  test('two FiberFillPlaceholder with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberFillPlaceholder(fill: FiberFill.color(Color(0xFF000001)));

    // Act
    const second = FiberFillPlaceholder(fill: FiberFill.color(Color(0xFF000001)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberFillPlaceholder(fill: FiberFill.none()), isNot(first));
    expect(first, isA<FiberImagePlaceholder>());
  });

  test('copyWith of FiberFillPlaceholder sets and clears fill alone', () {
    // Arrange
    const first = FiberFillPlaceholder(fill: FiberFill.color(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());

    expect(cleared.fill, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberShimmerPlaceholder with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberShimmerPlaceholder(shimmer: FiberShimmer(period: Duration(milliseconds: 1)));

    // Act
    const second = FiberShimmerPlaceholder(shimmer: FiberShimmer(period: Duration(milliseconds: 1)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberShimmerPlaceholder(shimmer: FiberShimmer(period: Duration(milliseconds: 2))), isNot(first));
    expect(first, isA<FiberImagePlaceholder>());
  });

  test('copyWith of FiberShimmerPlaceholder sets and clears shimmer alone', () {
    // Arrange
    const first = FiberShimmerPlaceholder(shimmer: FiberShimmer(period: Duration(milliseconds: 1)));

    // Act
    final changed = first.copyWith(shimmer: () => const FiberShimmer(period: Duration(milliseconds: 2)));
    final cleared = first.copyWith(shimmer: () => null);

    // Assert
    expect(changed.shimmer, const FiberShimmer(period: Duration(milliseconds: 2)));

    expect(cleared.shimmer, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberBlurredPlaceholder with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBlurredPlaceholder(fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    const second = FiberBlurredPlaceholder(fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberBlurredPlaceholder(fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 200))),
      isNot(first),
    );
    expect(first, isA<FiberImagePlaceholder>());
  });

  test('copyWith of FiberBlurredPlaceholder sets and clears fadeMotion alone', () {
    // Arrange
    const first = FiberBlurredPlaceholder(fadeMotion: FiberMotionSpec.timing(duration: Duration(milliseconds: 100)));

    // Act
    final changed = first.copyWith(
      fadeMotion: () => const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)),
    );
    final cleared = first.copyWith(fadeMotion: () => null);

    // Assert
    expect(changed.fadeMotion, const FiberMotionSpec.timing(duration: Duration(milliseconds: 200)));

    expect(cleared.fadeMotion, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberIconPlaceholder with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberIconPlaceholder(color: Color(0xFF000001), size: 1, fill: FiberFill.color(Color(0xFF000001)));

    // Act
    const second = FiberIconPlaceholder(color: Color(0xFF000001), size: 1, fill: FiberFill.color(Color(0xFF000001)));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberIconPlaceholder(color: Color(0xFF000002), size: 2, fill: FiberFill.none()), isNot(first));
    expect(first, isA<FiberImagePlaceholder>());
  });

  test('copyWith of FiberIconPlaceholder sets and clears color alone', () {
    // Arrange
    const first = FiberIconPlaceholder(color: Color(0xFF000001), size: 1, fill: FiberFill.color(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.size, first.size);
    expect(changed.fill, first.fill);
    expect(cleared.color, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberIconPlaceholder sets and clears size alone', () {
    // Arrange
    const first = FiberIconPlaceholder(color: Color(0xFF000001), size: 1, fill: FiberFill.color(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(size: () => 2);
    final cleared = first.copyWith(size: () => null);

    // Assert
    expect(changed.size, 2);
    expect(changed.color, first.color);
    expect(changed.fill, first.fill);
    expect(cleared.size, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberIconPlaceholder sets and clears fill alone', () {
    // Arrange
    const first = FiberIconPlaceholder(color: Color(0xFF000001), size: 1, fill: FiberFill.color(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.color, first.color);
    expect(changed.size, first.size);
    expect(cleared.fill, isNull);
    expect(first.copyWith(), first);
  });

  test('two FiberInitialsPlaceholder with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberInitialsPlaceholder(textStyle: TextStyle(fontSize: 1), fill: FiberFill.color(Color(0xFF000001)));

    // Act
    const second = FiberInitialsPlaceholder(
      textStyle: TextStyle(fontSize: 1),
      fill: FiberFill.color(Color(0xFF000001)),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberInitialsPlaceholder(textStyle: TextStyle(fontSize: 2), fill: FiberFill.none()), isNot(first));
    expect(first, isA<FiberImagePlaceholder>());
  });

  test('copyWith of FiberInitialsPlaceholder sets and clears textStyle alone', () {
    // Arrange
    const first = FiberInitialsPlaceholder(textStyle: TextStyle(fontSize: 1), fill: FiberFill.color(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(textStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(textStyle: () => null);

    // Assert
    expect(changed.textStyle, const TextStyle(fontSize: 2));
    expect(changed.fill, first.fill);
    expect(cleared.textStyle, isNull);
    expect(first.copyWith(), first);
  });

  test('copyWith of FiberInitialsPlaceholder sets and clears fill alone', () {
    // Arrange
    const first = FiberInitialsPlaceholder(textStyle: TextStyle(fontSize: 1), fill: FiberFill.color(Color(0xFF000001)));

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.textStyle, first.textStyle);
    expect(cleared.fill, isNull);
    expect(first.copyWith(), first);
  });
}
