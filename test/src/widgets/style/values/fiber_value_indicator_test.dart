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
  test('two FiberValueIndicator with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Act
    const second = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberValueIndicator(
        shape: FiberPillShape(),
        background: FiberFill.none(),
        textStyle: TextStyle(fontSize: 2),
        visibility: FiberValueIndicatorVisibility.always,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberValueIndicator sets and clears shape alone', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Act
    final changed = first.copyWith(shape: () => const FiberPillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberPillShape());
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(changed.visibility, first.visibility);
    expect(cleared.shape, isNull);
  });

  test('merge of FiberValueIndicator takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );
    final other = const FiberValueIndicator().copyWith(shape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberPillShape());
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
    expect(merged.visibility, first.visibility);
  });

  test('copyWith of FiberValueIndicator sets and clears background alone', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Act
    final changed = first.copyWith(background: () => const FiberFill.none());
    final cleared = first.copyWith(background: () => null);

    // Assert
    expect(changed.background, const FiberFill.none());
    expect(changed.shape, first.shape);
    expect(changed.textStyle, first.textStyle);
    expect(changed.visibility, first.visibility);
    expect(cleared.background, isNull);
  });

  test('merge of FiberValueIndicator takes background from the other when it sets it', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );
    final other = const FiberValueIndicator().copyWith(background: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.background, const FiberFill.none());
    expect(merged.shape, first.shape);
    expect(merged.textStyle, first.textStyle);
    expect(merged.visibility, first.visibility);
  });

  test('copyWith of FiberValueIndicator sets and clears textStyle alone', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Act
    final changed = first.copyWith(textStyle: () => const TextStyle(fontSize: 2));
    final cleared = first.copyWith(textStyle: () => null);

    // Assert
    expect(changed.textStyle, const TextStyle(fontSize: 2));
    expect(changed.shape, first.shape);
    expect(changed.background, first.background);
    expect(changed.visibility, first.visibility);
    expect(cleared.textStyle, isNull);
  });

  test('merge of FiberValueIndicator takes textStyle from the other when it sets it', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );
    final other = const FiberValueIndicator().copyWith(textStyle: () => const TextStyle(fontSize: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.textStyle, const TextStyle(fontSize: 2));
    expect(merged.shape, first.shape);
    expect(merged.background, first.background);
    expect(merged.visibility, first.visibility);
  });

  test('copyWith of FiberValueIndicator sets and clears visibility alone', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Act
    final changed = first.copyWith(visibility: () => FiberValueIndicatorVisibility.always);
    final cleared = first.copyWith(visibility: () => null);

    // Assert
    expect(changed.visibility, FiberValueIndicatorVisibility.always);
    expect(changed.shape, first.shape);
    expect(changed.background, first.background);
    expect(changed.textStyle, first.textStyle);
    expect(cleared.visibility, isNull);
  });

  test('merge of FiberValueIndicator takes visibility from the other when it sets it', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );
    final other = const FiberValueIndicator().copyWith(visibility: () => FiberValueIndicatorVisibility.always);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.visibility, FiberValueIndicatorVisibility.always);
    expect(merged.shape, first.shape);
    expect(merged.background, first.background);
    expect(merged.textStyle, first.textStyle);
  });

  test('merge of FiberValueIndicator keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberValueIndicator(
      shape: FiberRectangleShape(),
      background: FiberFill.color(Color(0xFF000001)),
      textStyle: TextStyle(fontSize: 1),
      visibility: FiberValueIndicatorVisibility.never,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
