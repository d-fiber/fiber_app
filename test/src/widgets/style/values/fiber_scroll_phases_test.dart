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
  test('two FiberScrollPhases with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );

    // Act
    const second = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberScrollPhases(
        top: FiberTransitionValues(opacity: 0),
        center: FiberTransitionValues(opacity: 0),
        bottom: FiberTransitionValues(opacity: 0),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberScrollPhases sets and clears top alone', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );

    // Act
    final changed = first.copyWith(top: () => const FiberTransitionValues(opacity: 0));
    final cleared = first.copyWith(top: () => null);

    // Assert
    expect(changed.top, const FiberTransitionValues(opacity: 0));
    expect(changed.center, first.center);
    expect(changed.bottom, first.bottom);
    expect(cleared.top, isNull);
  });

  test('merge of FiberScrollPhases takes top from the other when it sets it', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );
    final other = const FiberScrollPhases().copyWith(top: () => const FiberTransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.top, const FiberTransitionValues(opacity: 0));
    expect(merged.center, first.center);
    expect(merged.bottom, first.bottom);
  });

  test('copyWith of FiberScrollPhases sets and clears center alone', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );

    // Act
    final changed = first.copyWith(center: () => const FiberTransitionValues(opacity: 0));
    final cleared = first.copyWith(center: () => null);

    // Assert
    expect(changed.center, const FiberTransitionValues(opacity: 0));
    expect(changed.top, first.top);
    expect(changed.bottom, first.bottom);
    expect(cleared.center, isNull);
  });

  test('merge of FiberScrollPhases takes center from the other when it sets it', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );
    final other = const FiberScrollPhases().copyWith(center: () => const FiberTransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.center, const FiberTransitionValues(opacity: 0));
    expect(merged.top, first.top);
    expect(merged.bottom, first.bottom);
  });

  test('copyWith of FiberScrollPhases sets and clears bottom alone', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );

    // Act
    final changed = first.copyWith(bottom: () => const FiberTransitionValues(opacity: 0));
    final cleared = first.copyWith(bottom: () => null);

    // Assert
    expect(changed.bottom, const FiberTransitionValues(opacity: 0));
    expect(changed.top, first.top);
    expect(changed.center, first.center);
    expect(cleared.bottom, isNull);
  });

  test('merge of FiberScrollPhases takes bottom from the other when it sets it', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );
    final other = const FiberScrollPhases().copyWith(bottom: () => const FiberTransitionValues(opacity: 0));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.bottom, const FiberTransitionValues(opacity: 0));
    expect(merged.top, first.top);
    expect(merged.center, first.center);
  });

  test('merge of FiberScrollPhases keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberScrollPhases(
      top: FiberTransitionValues(opacity: 1),
      center: FiberTransitionValues(opacity: 1),
      bottom: FiberTransitionValues(opacity: 1),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
