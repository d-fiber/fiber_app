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
  test('two FiberHapticRule with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);

    // Act
    const second = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberHapticRule(trigger: FiberHapticTrigger.actionFailed, kind: FiberHapticKind.pathComplete, intensity: 2),
      isNot(first),
    );
  });

  test('copyWith of FiberHapticRule changes trigger alone', () {
    // Arrange
    const first = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);

    // Act
    final changed = first.copyWith(trigger: FiberHapticTrigger.actionFailed);

    // Assert
    expect(changed.trigger, FiberHapticTrigger.actionFailed);
    expect(changed.kind, first.kind);
    expect(changed.intensity, first.intensity);
  });

  test('copyWith of FiberHapticRule changes kind alone', () {
    // Arrange
    const first = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);

    // Act
    final changed = first.copyWith(kind: FiberHapticKind.pathComplete);

    // Assert
    expect(changed.kind, FiberHapticKind.pathComplete);
    expect(changed.trigger, first.trigger);
    expect(changed.intensity, first.intensity);
  });

  test('copyWith of FiberHapticRule sets and clears intensity alone', () {
    // Arrange
    const first = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);

    // Act
    final changed = first.copyWith(intensity: () => 2);
    final cleared = first.copyWith(intensity: () => null);

    // Assert
    expect(changed.intensity, 2);
    expect(changed.trigger, first.trigger);
    expect(changed.kind, first.kind);
    expect(cleared.intensity, isNull);
  });

  test('merge of FiberHapticRule takes intensity from the other when it sets it', () {
    // Arrange
    const first = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);
    final other = const FiberHapticRule(
      trigger: FiberHapticTrigger.tap,
      kind: FiberHapticKind.light,
    ).copyWith(intensity: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.intensity, 2);
    expect(merged.trigger, first.trigger);
    expect(merged.kind, first.kind);
  });

  test('merge of FiberHapticRule keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light, intensity: 1);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
