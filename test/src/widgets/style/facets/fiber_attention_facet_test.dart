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
  test('two FiberAttentionFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    const second = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberAttentionFacet(
        kind: FiberAttentionKind.rotatingBorder,
        interval: Duration(milliseconds: 200),
        repeatCount: 2,
        stopAfter: Duration(milliseconds: 200),
        isEssential: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberAttentionFacet sets and clears kind alone', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    final changed = first.copyWith(kind: () => FiberAttentionKind.rotatingBorder);
    final cleared = first.copyWith(kind: () => null);

    // Assert
    expect(changed.kind, FiberAttentionKind.rotatingBorder);
    expect(changed.interval, first.interval);
    expect(changed.repeatCount, first.repeatCount);
    expect(changed.stopAfter, first.stopAfter);
    expect(changed.isEssential, first.isEssential);
    expect(cleared.kind, isNull);
  });

  test('merge of FiberAttentionFacet takes kind from the other when it sets it', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );
    final other = const FiberAttentionFacet().copyWith(kind: () => FiberAttentionKind.rotatingBorder);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.kind, FiberAttentionKind.rotatingBorder);
    expect(merged.interval, first.interval);
    expect(merged.repeatCount, first.repeatCount);
    expect(merged.stopAfter, first.stopAfter);
    expect(merged.isEssential, first.isEssential);
  });

  test('copyWith of FiberAttentionFacet sets and clears interval alone', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    final changed = first.copyWith(interval: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(interval: () => null);

    // Assert
    expect(changed.interval, const Duration(milliseconds: 200));
    expect(changed.kind, first.kind);
    expect(changed.repeatCount, first.repeatCount);
    expect(changed.stopAfter, first.stopAfter);
    expect(changed.isEssential, first.isEssential);
    expect(cleared.interval, isNull);
  });

  test('merge of FiberAttentionFacet takes interval from the other when it sets it', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );
    final other = const FiberAttentionFacet().copyWith(interval: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.interval, const Duration(milliseconds: 200));
    expect(merged.kind, first.kind);
    expect(merged.repeatCount, first.repeatCount);
    expect(merged.stopAfter, first.stopAfter);
    expect(merged.isEssential, first.isEssential);
  });

  test('copyWith of FiberAttentionFacet sets and clears repeatCount alone', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    final changed = first.copyWith(repeatCount: () => 2);
    final cleared = first.copyWith(repeatCount: () => null);

    // Assert
    expect(changed.repeatCount, 2);
    expect(changed.kind, first.kind);
    expect(changed.interval, first.interval);
    expect(changed.stopAfter, first.stopAfter);
    expect(changed.isEssential, first.isEssential);
    expect(cleared.repeatCount, isNull);
  });

  test('merge of FiberAttentionFacet takes repeatCount from the other when it sets it', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );
    final other = const FiberAttentionFacet().copyWith(repeatCount: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.repeatCount, 2);
    expect(merged.kind, first.kind);
    expect(merged.interval, first.interval);
    expect(merged.stopAfter, first.stopAfter);
    expect(merged.isEssential, first.isEssential);
  });

  test('copyWith of FiberAttentionFacet sets and clears stopAfter alone', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    final changed = first.copyWith(stopAfter: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(stopAfter: () => null);

    // Assert
    expect(changed.stopAfter, const Duration(milliseconds: 200));
    expect(changed.kind, first.kind);
    expect(changed.interval, first.interval);
    expect(changed.repeatCount, first.repeatCount);
    expect(changed.isEssential, first.isEssential);
    expect(cleared.stopAfter, isNull);
  });

  test('merge of FiberAttentionFacet takes stopAfter from the other when it sets it', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );
    final other = const FiberAttentionFacet().copyWith(stopAfter: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.stopAfter, const Duration(milliseconds: 200));
    expect(merged.kind, first.kind);
    expect(merged.interval, first.interval);
    expect(merged.repeatCount, first.repeatCount);
    expect(merged.isEssential, first.isEssential);
  });

  test('copyWith of FiberAttentionFacet sets and clears isEssential alone', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    final changed = first.copyWith(isEssential: () => false);
    final cleared = first.copyWith(isEssential: () => null);

    // Assert
    expect(changed.isEssential, false);
    expect(changed.kind, first.kind);
    expect(changed.interval, first.interval);
    expect(changed.repeatCount, first.repeatCount);
    expect(changed.stopAfter, first.stopAfter);
    expect(cleared.isEssential, isNull);
  });

  test('merge of FiberAttentionFacet takes isEssential from the other when it sets it', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );
    final other = const FiberAttentionFacet().copyWith(isEssential: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isEssential, false);
    expect(merged.kind, first.kind);
    expect(merged.interval, first.interval);
    expect(merged.repeatCount, first.repeatCount);
    expect(merged.stopAfter, first.stopAfter);
  });

  test('merge of FiberAttentionFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberAttentionFacet(
      kind: FiberAttentionKind.pulse,
      interval: Duration(milliseconds: 100),
      repeatCount: 1,
      stopAfter: Duration(milliseconds: 100),
      isEssential: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
