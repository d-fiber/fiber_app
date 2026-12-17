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
  test('two FiberHapticEvent with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Act
    const second = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberHapticEvent(
        time: Duration(milliseconds: 200),
        kind: FiberHapticKind.pathComplete,
        intensity: 2,
        sharpness: 2,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberHapticEvent changes time alone', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Act
    final changed = first.copyWith(time: const Duration(milliseconds: 200));

    // Assert
    expect(changed.time, const Duration(milliseconds: 200));
    expect(changed.kind, first.kind);
    expect(changed.intensity, first.intensity);
    expect(changed.sharpness, first.sharpness);
  });

  test('copyWith of FiberHapticEvent changes kind alone', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Act
    final changed = first.copyWith(kind: FiberHapticKind.pathComplete);

    // Assert
    expect(changed.kind, FiberHapticKind.pathComplete);
    expect(changed.time, first.time);
    expect(changed.intensity, first.intensity);
    expect(changed.sharpness, first.sharpness);
  });

  test('copyWith of FiberHapticEvent sets and clears intensity alone', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Act
    final changed = first.copyWith(intensity: () => 2);
    final cleared = first.copyWith(intensity: () => null);

    // Assert
    expect(changed.intensity, 2);
    expect(changed.time, first.time);
    expect(changed.kind, first.kind);
    expect(changed.sharpness, first.sharpness);
    expect(cleared.intensity, isNull);
  });

  test('merge of FiberHapticEvent takes intensity from the other when it sets it', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );
    final other = const FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
    ).copyWith(intensity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.intensity, 2);
    expect(merged.time, first.time);
    expect(merged.kind, first.kind);
    expect(merged.sharpness, first.sharpness);
  });

  test('copyWith of FiberHapticEvent sets and clears sharpness alone', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Act
    final changed = first.copyWith(sharpness: () => 2);
    final cleared = first.copyWith(sharpness: () => null);

    // Assert
    expect(changed.sharpness, 2);
    expect(changed.time, first.time);
    expect(changed.kind, first.kind);
    expect(changed.intensity, first.intensity);
    expect(cleared.sharpness, isNull);
  });

  test('merge of FiberHapticEvent takes sharpness from the other when it sets it', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );
    final other = const FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
    ).copyWith(sharpness: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sharpness, 2);
    expect(merged.time, first.time);
    expect(merged.kind, first.kind);
    expect(merged.intensity, first.intensity);
  });

  test('merge of FiberHapticEvent keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberHapticEvent(
      time: Duration(milliseconds: 100),
      kind: FiberHapticKind.light,
      intensity: 1,
      sharpness: 1,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
