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
  test('two FiberRepeatWhileHeld with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));

    // Act
    const second = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberRepeatWhileHeld(delay: Duration(milliseconds: 200), interval: Duration(milliseconds: 200)),
      isNot(first),
    );
  });

  test('copyWith of FiberRepeatWhileHeld sets and clears delay alone', () {
    // Arrange
    const first = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));

    // Act
    final changed = first.copyWith(delay: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(delay: () => null);

    // Assert
    expect(changed.delay, const Duration(milliseconds: 200));
    expect(changed.interval, first.interval);
    expect(cleared.delay, isNull);
  });

  test('merge of FiberRepeatWhileHeld takes delay from the other when it sets it', () {
    // Arrange
    const first = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));
    final other = const FiberRepeatWhileHeld().copyWith(delay: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.delay, const Duration(milliseconds: 200));
    expect(merged.interval, first.interval);
  });

  test('copyWith of FiberRepeatWhileHeld sets and clears interval alone', () {
    // Arrange
    const first = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));

    // Act
    final changed = first.copyWith(interval: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(interval: () => null);

    // Assert
    expect(changed.interval, const Duration(milliseconds: 200));
    expect(changed.delay, first.delay);
    expect(cleared.interval, isNull);
  });

  test('merge of FiberRepeatWhileHeld takes interval from the other when it sets it', () {
    // Arrange
    const first = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));
    final other = const FiberRepeatWhileHeld().copyWith(interval: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.interval, const Duration(milliseconds: 200));
    expect(merged.delay, first.delay);
  });

  test('merge of FiberRepeatWhileHeld keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberRepeatWhileHeld(delay: Duration(milliseconds: 100), interval: Duration(milliseconds: 100));

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
