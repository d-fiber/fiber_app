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
  test('two FiberTransitionValues with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    const second = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberTransitionValues(opacity: 2, scale: 2, offset: FiberOffset(dx: 2, dy: 2), blur: 2, rotationTurns: 2),
      isNot(first),
    );
  });

  test('copyWith of FiberTransitionValues sets and clears opacity alone', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    final changed = first.copyWith(opacity: () => 2);
    final cleared = first.copyWith(opacity: () => null);

    // Assert
    expect(changed.opacity, 2);
    expect(changed.scale, first.scale);
    expect(changed.offset, first.offset);
    expect(changed.blur, first.blur);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(cleared.opacity, isNull);
  });

  test('merge of FiberTransitionValues takes opacity from the other when it sets it', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );
    final other = const FiberTransitionValues().copyWith(opacity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.opacity, 2);
    expect(merged.scale, first.scale);
    expect(merged.offset, first.offset);
    expect(merged.blur, first.blur);
    expect(merged.rotationTurns, first.rotationTurns);
  });

  test('copyWith of FiberTransitionValues sets and clears scale alone', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    final changed = first.copyWith(scale: () => 2);
    final cleared = first.copyWith(scale: () => null);

    // Assert
    expect(changed.scale, 2);
    expect(changed.opacity, first.opacity);
    expect(changed.offset, first.offset);
    expect(changed.blur, first.blur);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(cleared.scale, isNull);
  });

  test('merge of FiberTransitionValues takes scale from the other when it sets it', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );
    final other = const FiberTransitionValues().copyWith(scale: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.scale, 2);
    expect(merged.opacity, first.opacity);
    expect(merged.offset, first.offset);
    expect(merged.blur, first.blur);
    expect(merged.rotationTurns, first.rotationTurns);
  });

  test('copyWith of FiberTransitionValues sets and clears offset alone', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    final changed = first.copyWith(offset: () => const FiberOffset(dx: 2, dy: 2));
    final cleared = first.copyWith(offset: () => null);

    // Assert
    expect(changed.offset, const FiberOffset(dx: 2, dy: 2));
    expect(changed.opacity, first.opacity);
    expect(changed.scale, first.scale);
    expect(changed.blur, first.blur);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(cleared.offset, isNull);
  });

  test('merge of FiberTransitionValues takes offset from the other when it sets it', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );
    final other = const FiberTransitionValues().copyWith(offset: () => const FiberOffset(dx: 2, dy: 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.offset, const FiberOffset(dx: 2, dy: 2));
    expect(merged.opacity, first.opacity);
    expect(merged.scale, first.scale);
    expect(merged.blur, first.blur);
    expect(merged.rotationTurns, first.rotationTurns);
  });

  test('copyWith of FiberTransitionValues sets and clears blur alone', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    final changed = first.copyWith(blur: () => 2);
    final cleared = first.copyWith(blur: () => null);

    // Assert
    expect(changed.blur, 2);
    expect(changed.opacity, first.opacity);
    expect(changed.scale, first.scale);
    expect(changed.offset, first.offset);
    expect(changed.rotationTurns, first.rotationTurns);
    expect(cleared.blur, isNull);
  });

  test('merge of FiberTransitionValues takes blur from the other when it sets it', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );
    final other = const FiberTransitionValues().copyWith(blur: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blur, 2);
    expect(merged.opacity, first.opacity);
    expect(merged.scale, first.scale);
    expect(merged.offset, first.offset);
    expect(merged.rotationTurns, first.rotationTurns);
  });

  test('copyWith of FiberTransitionValues sets and clears rotationTurns alone', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    final changed = first.copyWith(rotationTurns: () => 2);
    final cleared = first.copyWith(rotationTurns: () => null);

    // Assert
    expect(changed.rotationTurns, 2);
    expect(changed.opacity, first.opacity);
    expect(changed.scale, first.scale);
    expect(changed.offset, first.offset);
    expect(changed.blur, first.blur);
    expect(cleared.rotationTurns, isNull);
  });

  test('merge of FiberTransitionValues takes rotationTurns from the other when it sets it', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );
    final other = const FiberTransitionValues().copyWith(rotationTurns: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rotationTurns, 2);
    expect(merged.opacity, first.opacity);
    expect(merged.scale, first.scale);
    expect(merged.offset, first.offset);
    expect(merged.blur, first.blur);
  });

  test('merge of FiberTransitionValues keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberTransitionValues(
      opacity: 1,
      scale: 1,
      offset: FiberOffset(dx: 1, dy: 1),
      blur: 1,
      rotationTurns: 1,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
