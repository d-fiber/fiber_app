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
  test('two FiberEdgeFade with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Act
    const second = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberEdgeFade(size: 2, isStartFaded: false, isEndFaded: false, style: FiberEdgeFadeStyle.hard),
      isNot(first),
    );
  });

  test('copyWith of FiberEdgeFade sets and clears size alone', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Act
    final changed = first.copyWith(size: () => 2);
    final cleared = first.copyWith(size: () => null);

    // Assert
    expect(changed.size, 2);
    expect(changed.isStartFaded, first.isStartFaded);
    expect(changed.isEndFaded, first.isEndFaded);
    expect(changed.style, first.style);
    expect(cleared.size, isNull);
  });

  test('merge of FiberEdgeFade takes size from the other when it sets it', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);
    final other = const FiberEdgeFade().copyWith(size: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.size, 2);
    expect(merged.isStartFaded, first.isStartFaded);
    expect(merged.isEndFaded, first.isEndFaded);
    expect(merged.style, first.style);
  });

  test('copyWith of FiberEdgeFade sets and clears isStartFaded alone', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Act
    final changed = first.copyWith(isStartFaded: () => false);
    final cleared = first.copyWith(isStartFaded: () => null);

    // Assert
    expect(changed.isStartFaded, false);
    expect(changed.size, first.size);
    expect(changed.isEndFaded, first.isEndFaded);
    expect(changed.style, first.style);
    expect(cleared.isStartFaded, isNull);
  });

  test('merge of FiberEdgeFade takes isStartFaded from the other when it sets it', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);
    final other = const FiberEdgeFade().copyWith(isStartFaded: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isStartFaded, false);
    expect(merged.size, first.size);
    expect(merged.isEndFaded, first.isEndFaded);
    expect(merged.style, first.style);
  });

  test('copyWith of FiberEdgeFade sets and clears isEndFaded alone', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Act
    final changed = first.copyWith(isEndFaded: () => false);
    final cleared = first.copyWith(isEndFaded: () => null);

    // Assert
    expect(changed.isEndFaded, false);
    expect(changed.size, first.size);
    expect(changed.isStartFaded, first.isStartFaded);
    expect(changed.style, first.style);
    expect(cleared.isEndFaded, isNull);
  });

  test('merge of FiberEdgeFade takes isEndFaded from the other when it sets it', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);
    final other = const FiberEdgeFade().copyWith(isEndFaded: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEndFaded, false);
    expect(merged.size, first.size);
    expect(merged.isStartFaded, first.isStartFaded);
    expect(merged.style, first.style);
  });

  test('copyWith of FiberEdgeFade sets and clears style alone', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Act
    final changed = first.copyWith(style: () => FiberEdgeFadeStyle.hard);
    final cleared = first.copyWith(style: () => null);

    // Assert
    expect(changed.style, FiberEdgeFadeStyle.hard);
    expect(changed.size, first.size);
    expect(changed.isStartFaded, first.isStartFaded);
    expect(changed.isEndFaded, first.isEndFaded);
    expect(cleared.style, isNull);
  });

  test('merge of FiberEdgeFade takes style from the other when it sets it', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);
    final other = const FiberEdgeFade().copyWith(style: () => FiberEdgeFadeStyle.hard);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.style, FiberEdgeFadeStyle.hard);
    expect(merged.size, first.size);
    expect(merged.isStartFaded, first.isStartFaded);
    expect(merged.isEndFaded, first.isEndFaded);
  });

  test('merge of FiberEdgeFade keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberEdgeFade(size: 1, isStartFaded: true, isEndFaded: true, style: FiberEdgeFadeStyle.soft);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
