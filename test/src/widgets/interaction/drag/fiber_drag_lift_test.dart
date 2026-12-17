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
  test('two FiberDragLift with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);

    // Act
    const second = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberDragLift(scale: 2, shadow: FiberShadowLayers(elevation: 2), opacity: 2), isNot(first));
  });

  test('copyWith of FiberDragLift sets and clears scale alone', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);

    // Act
    final changed = first.copyWith(scale: () => 2);
    final cleared = first.copyWith(scale: () => null);

    // Assert
    expect(changed.scale, 2);
    expect(changed.shadow, first.shadow);
    expect(changed.opacity, first.opacity);
    expect(cleared.scale, isNull);
  });

  test('merge of FiberDragLift takes scale from the other when it sets it', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);
    final other = const FiberDragLift().copyWith(scale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scale, 2);
    expect(merged.shadow, first.shadow);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberDragLift sets and clears shadow alone', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);

    // Act
    final changed = first.copyWith(shadow: () => const FiberShadowLayers(elevation: 2));
    final cleared = first.copyWith(shadow: () => null);

    // Assert
    expect(changed.shadow, const FiberShadowLayers(elevation: 2));
    expect(changed.scale, first.scale);
    expect(changed.opacity, first.opacity);
    expect(cleared.shadow, isNull);
  });

  test('merge of FiberDragLift takes shadow from the other when it sets it', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);
    final other = const FiberDragLift().copyWith(shadow: () => const FiberShadowLayers(elevation: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.shadow, const FiberShadowLayers(elevation: 2));
    expect(merged.scale, first.scale);
    expect(merged.opacity, first.opacity);
  });

  test('copyWith of FiberDragLift sets and clears opacity alone', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);

    // Act
    final changed = first.copyWith(opacity: () => 2);
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, 2);
    expect(changed.scale, first.scale);
    expect(changed.shadow, first.shadow);
    expect(cleared.opacity, isNull);
  });

  test('merge of FiberDragLift takes opacity from the other when it sets it', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);
    final other = const FiberDragLift().copyWith(opacity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.opacity, 2);
    expect(merged.scale, first.scale);
    expect(merged.shadow, first.shadow);
  });

  test('merge of FiberDragLift keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberDragLift(scale: 1, shadow: FiberShadowLayers(elevation: 1), opacity: 1);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
