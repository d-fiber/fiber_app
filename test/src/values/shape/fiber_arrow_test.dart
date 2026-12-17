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
  test('two FiberArrow with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Act
    const second = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberArrow(width: 2, height: 2, radius: 2, position: 2), isNot(first));
  });

  test('copyWith of FiberArrow sets and clears width alone', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Act
    final changed = first.copyWith(width: () => 2);
    final cleared = first.copyWith(width: () => null);

    // Assert
    expect(changed.width, 2);
    expect(changed.height, first.height);
    expect(changed.radius, first.radius);
    expect(changed.position, first.position);
    expect(cleared.width, isNull);
  });

  test('merge of FiberArrow takes width from the other when it sets it', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);
    final other = const FiberArrow().copyWith(width: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.width, 2);
    expect(merged.height, first.height);
    expect(merged.radius, first.radius);
    expect(merged.position, first.position);
  });

  test('copyWith of FiberArrow sets and clears height alone', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Act
    final changed = first.copyWith(height: () => 2);
    final cleared = first.copyWith(height: () => null);

    // Assert
    expect(changed.height, 2);
    expect(changed.width, first.width);
    expect(changed.radius, first.radius);
    expect(changed.position, first.position);
    expect(cleared.height, isNull);
  });

  test('merge of FiberArrow takes height from the other when it sets it', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);
    final other = const FiberArrow().copyWith(height: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.height, 2);
    expect(merged.width, first.width);
    expect(merged.radius, first.radius);
    expect(merged.position, first.position);
  });

  test('copyWith of FiberArrow sets and clears radius alone', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Act
    final changed = first.copyWith(radius: () => 2);
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.position, first.position);
    expect(cleared.radius, isNull);
  });

  test('merge of FiberArrow takes radius from the other when it sets it', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);
    final other = const FiberArrow().copyWith(radius: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.radius, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.position, first.position);
  });

  test('copyWith of FiberArrow sets and clears position alone', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Act
    final changed = first.copyWith(position: () => 2);
    final cleared = first.copyWith(position: () => null);

    // Assert
    expect(changed.position, 2);
    expect(changed.width, first.width);
    expect(changed.height, first.height);
    expect(changed.radius, first.radius);
    expect(cleared.position, isNull);
  });

  test('merge of FiberArrow takes position from the other when it sets it', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);
    final other = const FiberArrow().copyWith(position: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.position, 2);
    expect(merged.width, first.width);
    expect(merged.height, first.height);
    expect(merged.radius, first.radius);
  });

  test('merge of FiberArrow keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberArrow(width: 1, height: 1, radius: 1, position: 1);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
