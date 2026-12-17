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
  test('two Mask with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);

    // Act
    const second = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const Mask(fill: Fill.none(), mode: MaskMode.luminance, composite: MaskComposite.exclude), isNot(first));
  });

  test('copyWith of Mask changes fill alone', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);

    // Act
    final changed = first.copyWith(fill: const Fill.none());

    // Assert
    expect(changed.fill, const Fill.none());
    expect(changed.mode, first.mode);
    expect(changed.composite, first.composite);
  });

  test('copyWith of Mask sets and clears mode alone', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);

    // Act
    final changed = first.copyWith(mode: () => MaskMode.luminance);
    final cleared = first.copyWith(mode: () => null);

    // Assert
    expect(changed.mode, MaskMode.luminance);
    expect(changed.fill, first.fill);
    expect(changed.composite, first.composite);
    expect(cleared.mode, isNull);
  });

  test('merge of Mask takes mode from the other when it sets it', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);
    final other = const Mask(fill: Fill.color(Color(0xFF000001))).copyWith(mode: () => MaskMode.luminance);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.mode, MaskMode.luminance);
    expect(merged.fill, first.fill);
    expect(merged.composite, first.composite);
  });

  test('copyWith of Mask sets and clears composite alone', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);

    // Act
    final changed = first.copyWith(composite: () => MaskComposite.exclude);
    final cleared = first.copyWith(composite: () => null);

    // Assert
    expect(changed.composite, MaskComposite.exclude);
    expect(changed.fill, first.fill);
    expect(changed.mode, first.mode);
    expect(cleared.composite, isNull);
  });

  test('merge of Mask takes composite from the other when it sets it', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);
    final other = const Mask(fill: Fill.color(Color(0xFF000001))).copyWith(composite: () => MaskComposite.exclude);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.composite, MaskComposite.exclude);
    expect(merged.fill, first.fill);
    expect(merged.mode, first.mode);
  });

  test('merge of Mask keeps every value when the other is null or sets none', () {
    // Arrange
    const first = Mask(fill: Fill.color(Color(0xFF000001)), mode: MaskMode.alpha, composite: MaskComposite.add);

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
