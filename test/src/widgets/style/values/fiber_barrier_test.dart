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
  test('two FiberBarrier with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);

    // Act
    const second = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberBarrier(fill: FiberFill.none(), blurSigma: 2, isDismissible: false), isNot(first));
  });

  test('copyWith of FiberBarrier sets and clears fill alone', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);

    // Act
    final changed = first.copyWith(fill: () => const FiberFill.none());
    final cleared = first.copyWith(fill: () => null);

    // Assert
    expect(changed.fill, const FiberFill.none());
    expect(changed.blurSigma, first.blurSigma);
    expect(changed.isDismissible, first.isDismissible);
    expect(cleared.fill, isNull);
  });

  test('merge of FiberBarrier takes fill from the other when it sets it', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);
    final other = const FiberBarrier().copyWith(fill: () => const FiberFill.none());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.fill, const FiberFill.none());
    expect(merged.blurSigma, first.blurSigma);
    expect(merged.isDismissible, first.isDismissible);
  });

  test('copyWith of FiberBarrier sets and clears blurSigma alone', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);

    // Act
    final changed = first.copyWith(blurSigma: () => 2);
    final cleared = first.copyWith(blurSigma: () => null);

    // Assert
    expect(changed.blurSigma, 2);
    expect(changed.fill, first.fill);
    expect(changed.isDismissible, first.isDismissible);
    expect(cleared.blurSigma, isNull);
  });

  test('merge of FiberBarrier takes blurSigma from the other when it sets it', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);
    final other = const FiberBarrier().copyWith(blurSigma: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.blurSigma, 2);
    expect(merged.fill, first.fill);
    expect(merged.isDismissible, first.isDismissible);
  });

  test('copyWith of FiberBarrier sets and clears isDismissible alone', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);

    // Act
    final changed = first.copyWith(isDismissible: () => false);
    final cleared = first.copyWith(isDismissible: () => null);

    // Assert
    expect(changed.isDismissible, false);
    expect(changed.fill, first.fill);
    expect(changed.blurSigma, first.blurSigma);
    expect(cleared.isDismissible, isNull);
  });

  test('merge of FiberBarrier takes isDismissible from the other when it sets it', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);
    final other = const FiberBarrier().copyWith(isDismissible: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isDismissible, false);
    expect(merged.fill, first.fill);
    expect(merged.blurSigma, first.blurSigma);
  });

  test('merge of FiberBarrier keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberBarrier(fill: FiberFill.color(Color(0xFF000001)), blurSigma: 1, isDismissible: true);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
