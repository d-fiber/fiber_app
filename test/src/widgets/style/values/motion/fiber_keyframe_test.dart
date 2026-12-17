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
  test('two FiberKeyframe with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);

    // Act
    const second = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberKeyframe(value: 2, weight: 2, curve: FiberCurve.ease), isNot(first));
  });

  test('copyWith of FiberKeyframe changes value alone', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);

    // Act
    final changed = first.copyWith(value: 2);

    // Assert
    expect(changed.value, 2);
    expect(changed.weight, first.weight);
    expect(changed.curve, first.curve);
  });

  test('copyWith of FiberKeyframe sets and clears weight alone', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);

    // Act
    final changed = first.copyWith(weight: () => 2);
    final cleared = first.copyWith(weight: () => null);

    // Assert
    expect(changed.weight, 2);
    expect(changed.value, first.value);
    expect(changed.curve, first.curve);
    expect(cleared.weight, isNull);
  });

  test('merge of FiberKeyframe takes weight from the other when it sets it', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);
    final other = const FiberKeyframe(value: 1).copyWith(weight: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.weight, 2);
    expect(merged.value, first.value);
    expect(merged.curve, first.curve);
  });

  test('copyWith of FiberKeyframe sets and clears curve alone', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);

    // Act
    final changed = first.copyWith(curve: () => FiberCurve.ease);
    final cleared = first.copyWith(curve: () => null);

    // Assert
    expect(changed.curve, FiberCurve.ease);
    expect(changed.value, first.value);
    expect(changed.weight, first.weight);
    expect(cleared.curve, isNull);
  });

  test('merge of FiberKeyframe takes curve from the other when it sets it', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);
    final other = const FiberKeyframe(value: 1).copyWith(curve: () => FiberCurve.ease);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.curve, FiberCurve.ease);
    expect(merged.value, first.value);
    expect(merged.weight, first.weight);
  });

  test('merge of FiberKeyframe keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberKeyframe(value: 1, weight: 1, curve: FiberCurve.linear);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
