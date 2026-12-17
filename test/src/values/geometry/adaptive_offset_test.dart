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
  test('two AdaptiveOffset with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Act
    const second = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const AdaptiveOffset(dx: 2, dy: 2, isFractional: false, isDirectional: false), isNot(first));
  });

  test('copyWith of AdaptiveOffset changes dx alone', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Act
    final changed = first.copyWith(dx: 2);

    // Assert
    expect(changed.dx, 2);
    expect(changed.dy, first.dy);
    expect(changed.isFractional, first.isFractional);
    expect(changed.isDirectional, first.isDirectional);
  });

  test('copyWith of AdaptiveOffset changes dy alone', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Act
    final changed = first.copyWith(dy: 2);

    // Assert
    expect(changed.dy, 2);
    expect(changed.dx, first.dx);
    expect(changed.isFractional, first.isFractional);
    expect(changed.isDirectional, first.isDirectional);
  });

  test('copyWith of AdaptiveOffset sets and clears isFractional alone', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Act
    final changed = first.copyWith(isFractional: () => false);
    final cleared = first.copyWith(isFractional: () => null);

    // Assert
    expect(changed.isFractional, false);
    expect(changed.dx, first.dx);
    expect(changed.dy, first.dy);
    expect(changed.isDirectional, first.isDirectional);
    expect(cleared.isFractional, isNull);
  });

  test('merge of AdaptiveOffset takes isFractional from the other when it sets it', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);
    final other = const AdaptiveOffset(dx: 1, dy: 1).copyWith(isFractional: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isFractional, false);
    expect(merged.dx, first.dx);
    expect(merged.dy, first.dy);
    expect(merged.isDirectional, first.isDirectional);
  });

  test('copyWith of AdaptiveOffset sets and clears isDirectional alone', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Act
    final changed = first.copyWith(isDirectional: () => false);
    final cleared = first.copyWith(isDirectional: () => null);

    // Assert
    expect(changed.isDirectional, false);
    expect(changed.dx, first.dx);
    expect(changed.dy, first.dy);
    expect(changed.isFractional, first.isFractional);
    expect(cleared.isDirectional, isNull);
  });

  test('merge of AdaptiveOffset takes isDirectional from the other when it sets it', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);
    final other = const AdaptiveOffset(dx: 1, dy: 1).copyWith(isDirectional: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDirectional, false);
    expect(merged.dx, first.dx);
    expect(merged.dy, first.dy);
    expect(merged.isFractional, first.isFractional);
  });

  test('merge of AdaptiveOffset keeps every value when the other is null or sets none', () {
    // Arrange
    const first = AdaptiveOffset(dx: 1, dy: 1, isFractional: true, isDirectional: true);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
