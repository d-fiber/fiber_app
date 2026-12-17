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
  test('two FiberStopIndicator with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberStopIndicator(color: Color(0xFF000001), radius: 1);

    // Act
    const second = FiberStopIndicator(color: Color(0xFF000001), radius: 1);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const FiberStopIndicator(color: Color(0xFF000002), radius: 2), isNot(first));
  });

  test('copyWith of FiberStopIndicator sets and clears color alone', () {
    // Arrange
    const first = FiberStopIndicator(color: Color(0xFF000001), radius: 1);

    // Act
    final changed = first.copyWith(color: () => const Color(0xFF000002));
    final cleared = first.copyWith(color: () => null);

    // Assert
    expect(changed.color, const Color(0xFF000002));
    expect(changed.radius, first.radius);
    expect(cleared.color, isNull);
  });

  test('merge of FiberStopIndicator takes color from the other when it sets it', () {
    // Arrange
    const first = FiberStopIndicator(color: Color(0xFF000001), radius: 1);
    final other = const FiberStopIndicator().copyWith(color: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.color, const Color(0xFF000002));
    expect(merged.radius, first.radius);
  });

  test('copyWith of FiberStopIndicator sets and clears radius alone', () {
    // Arrange
    const first = FiberStopIndicator(color: Color(0xFF000001), radius: 1);

    // Act
    final changed = first.copyWith(radius: () => 2);
    final cleared = first.copyWith(radius: () => null);

    // Assert
    expect(changed.radius, 2);
    expect(changed.color, first.color);
    expect(cleared.radius, isNull);
  });

  test('merge of FiberStopIndicator takes radius from the other when it sets it', () {
    // Arrange
    const first = FiberStopIndicator(color: Color(0xFF000001), radius: 1);
    final other = const FiberStopIndicator().copyWith(radius: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.radius, 2);
    expect(merged.color, first.color);
  });

  test('merge of FiberStopIndicator keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberStopIndicator(color: Color(0xFF000001), radius: 1);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
