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
  test('two Shimmer with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    const second = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const Shimmer(
        baseColor: Color(0xFF000002),
        highlightColor: Color(0xFF000002),
        period: Duration(milliseconds: 200),
        direction: Axis.vertical,
        isReversed: false,
        mode: ShimmerMode.pulse,
      ),
      isNot(first),
    );
  });

  test('copyWith of Shimmer sets and clears baseColor alone', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final changed = first.copyWith(baseColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(baseColor: () => null);

    // Assert
    expect(changed.baseColor, const Color(0xFF000002));
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.period, first.period);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.mode, first.mode);
    expect(cleared.baseColor, isNull);
  });

  test('merge of Shimmer takes baseColor from the other when it sets it', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );
    final other = const Shimmer().copyWith(baseColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.baseColor, const Color(0xFF000002));
    expect(merged.highlightColor, first.highlightColor);
    expect(merged.period, first.period);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.mode, first.mode);
  });

  test('copyWith of Shimmer sets and clears highlightColor alone', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final changed = first.copyWith(highlightColor: () => const Color(0xFF000002));
    final cleared = first.copyWith(highlightColor: () => null);

    // Assert
    expect(changed.highlightColor, const Color(0xFF000002));
    expect(changed.baseColor, first.baseColor);
    expect(changed.period, first.period);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.mode, first.mode);
    expect(cleared.highlightColor, isNull);
  });

  test('merge of Shimmer takes highlightColor from the other when it sets it', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );
    final other = const Shimmer().copyWith(highlightColor: () => const Color(0xFF000002));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.highlightColor, const Color(0xFF000002));
    expect(merged.baseColor, first.baseColor);
    expect(merged.period, first.period);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.mode, first.mode);
  });

  test('copyWith of Shimmer sets and clears period alone', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final changed = first.copyWith(period: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(period: () => null);

    // Assert
    expect(changed.period, const Duration(milliseconds: 200));
    expect(changed.baseColor, first.baseColor);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(changed.mode, first.mode);
    expect(cleared.period, isNull);
  });

  test('merge of Shimmer takes period from the other when it sets it', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );
    final other = const Shimmer().copyWith(period: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.period, const Duration(milliseconds: 200));
    expect(merged.baseColor, first.baseColor);
    expect(merged.highlightColor, first.highlightColor);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
    expect(merged.mode, first.mode);
  });

  test('copyWith of Shimmer sets and clears direction alone', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final changed = first.copyWith(direction: () => Axis.vertical);
    final cleared = first.copyWith(direction: () => null);

    // Assert
    expect(changed.direction, Axis.vertical);
    expect(changed.baseColor, first.baseColor);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.period, first.period);
    expect(changed.isReversed, first.isReversed);
    expect(changed.mode, first.mode);
    expect(cleared.direction, isNull);
  });

  test('merge of Shimmer takes direction from the other when it sets it', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );
    final other = const Shimmer().copyWith(direction: () => Axis.vertical);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.direction, Axis.vertical);
    expect(merged.baseColor, first.baseColor);
    expect(merged.highlightColor, first.highlightColor);
    expect(merged.period, first.period);
    expect(merged.isReversed, first.isReversed);
    expect(merged.mode, first.mode);
  });

  test('copyWith of Shimmer sets and clears isReversed alone', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final changed = first.copyWith(isReversed: () => false);
    final cleared = first.copyWith(isReversed: () => null);

    // Assert
    expect(changed.isReversed, false);
    expect(changed.baseColor, first.baseColor);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.period, first.period);
    expect(changed.direction, first.direction);
    expect(changed.mode, first.mode);
    expect(cleared.isReversed, isNull);
  });

  test('merge of Shimmer takes isReversed from the other when it sets it', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );
    final other = const Shimmer().copyWith(isReversed: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isReversed, false);
    expect(merged.baseColor, first.baseColor);
    expect(merged.highlightColor, first.highlightColor);
    expect(merged.period, first.period);
    expect(merged.direction, first.direction);
    expect(merged.mode, first.mode);
  });

  test('copyWith of Shimmer sets and clears mode alone', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final changed = first.copyWith(mode: () => ShimmerMode.pulse);
    final cleared = first.copyWith(mode: () => null);

    // Assert
    expect(changed.mode, ShimmerMode.pulse);
    expect(changed.baseColor, first.baseColor);
    expect(changed.highlightColor, first.highlightColor);
    expect(changed.period, first.period);
    expect(changed.direction, first.direction);
    expect(changed.isReversed, first.isReversed);
    expect(cleared.mode, isNull);
  });

  test('merge of Shimmer takes mode from the other when it sets it', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );
    final other = const Shimmer().copyWith(mode: () => ShimmerMode.pulse);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mode, ShimmerMode.pulse);
    expect(merged.baseColor, first.baseColor);
    expect(merged.highlightColor, first.highlightColor);
    expect(merged.period, first.period);
    expect(merged.direction, first.direction);
    expect(merged.isReversed, first.isReversed);
  });

  test('merge of Shimmer keeps every value when the other is null or sets none', () {
    // Arrange
    const first = Shimmer(
      baseColor: Color(0xFF000001),
      highlightColor: Color(0xFF000001),
      period: Duration(milliseconds: 100),
      direction: Axis.horizontal,
      isReversed: true,
      mode: ShimmerMode.wave,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
