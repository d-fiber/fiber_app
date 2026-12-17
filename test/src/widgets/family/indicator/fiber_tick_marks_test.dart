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
  test('two FiberTickMarks with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Act
    const second = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberTickMarks(
        size: 2,
        shape: FiberPillShape(),
        activeColor: Color(0xFF000002),
        inactiveColor: Color(0xFF000002),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberTickMarks sets and clears size alone', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(size: () => 2);
    final cleared = first.copyWith(size: () => null);

    // Assert
    expect(changed.size, 2);
    expect(changed.shape, first.shape);
    expect(changed.activeColor, first.activeColor);
    expect(changed.inactiveColor, first.inactiveColor);
    expect(cleared.size, isNull);
  });

  test('merge of FiberTickMarks takes size from the other when it sets it', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );
    final other = const FiberTickMarks().copyWith(size: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.size, 2);
    expect(merged.shape, first.shape);
    expect(merged.activeColor, first.activeColor);
    expect(merged.inactiveColor, first.inactiveColor);
  });

  test('copyWith of FiberTickMarks sets and clears shape alone', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(shape: () => const FiberPillShape());
    final cleared = first.copyWith(shape: () => null);

    // Assert
    expect(changed.shape, const FiberPillShape());
    expect(changed.size, first.size);
    expect(changed.activeColor, first.activeColor);
    expect(changed.inactiveColor, first.inactiveColor);
    expect(cleared.shape, isNull);
  });

  test('merge of FiberTickMarks takes shape from the other when it sets it', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );
    final other = const FiberTickMarks().copyWith(shape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shape, const FiberPillShape());
    expect(merged.size, first.size);
    expect(merged.activeColor, first.activeColor);
    expect(merged.inactiveColor, first.inactiveColor);
  });

  test('copyWith of FiberTickMarks sets and clears activeColor alone', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(activeColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(activeColor: () => null);

    // Assert
    expect(changed.activeColor, const Color(0xFF000002));
    expect(changed.size, first.size);
    expect(changed.shape, first.shape);
    expect(changed.inactiveColor, first.inactiveColor);
    expect(cleared.activeColor, isNull);
  });

  test('merge of FiberTickMarks takes activeColor from the other when it sets it', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );
    final other = const FiberTickMarks().copyWith(activeColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.activeColor, const Color(0xFF000002));
    expect(merged.size, first.size);
    expect(merged.shape, first.shape);
    expect(merged.inactiveColor, first.inactiveColor);
  });

  test('copyWith of FiberTickMarks sets and clears inactiveColor alone', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Act
    final changed = first.copyWith(inactiveColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(inactiveColor: () => null);

    // Assert
    expect(changed.inactiveColor, const Color(0xFF000002));
    expect(changed.size, first.size);
    expect(changed.shape, first.shape);
    expect(changed.activeColor, first.activeColor);
    expect(cleared.inactiveColor, isNull);
  });

  test('merge of FiberTickMarks takes inactiveColor from the other when it sets it', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );
    final other = const FiberTickMarks().copyWith(inactiveColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.inactiveColor, const Color(0xFF000002));
    expect(merged.size, first.size);
    expect(merged.shape, first.shape);
    expect(merged.activeColor, first.activeColor);
  });

  test('merge of FiberTickMarks keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberTickMarks(
      size: 1,
      shape: FiberRectangleShape(),
      activeColor: Color(0xFF000001),
      inactiveColor: Color(0xFF000001),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
