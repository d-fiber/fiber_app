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
  test('two FiberScrollEffectFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    const second = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberScrollEffectFacet(
        parallax: 2,
        phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 0)),
        pinning: FiberPinning.snap,
        isTitleCollapsed: false,
        isStretchedOnOverscroll: false,
        isHiddenOnScroll: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberScrollEffectFacet sets and clears parallax alone', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final changed = first.copyWith(parallax: () => 2);
    final cleared = first.copyWith(parallax: () => null);

    // Assert
    expect(changed.parallax, 2);
    expect(changed.phases, first.phases);
    expect(changed.pinning, first.pinning);
    expect(changed.isTitleCollapsed, first.isTitleCollapsed);
    expect(changed.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(changed.isHiddenOnScroll, first.isHiddenOnScroll);
    expect(cleared.parallax, isNull);
  });

  test('merge of FiberScrollEffectFacet takes parallax from the other when it sets it', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );
    final other = const FiberScrollEffectFacet().copyWith(parallax: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.parallax, 2);
    expect(merged.phases, first.phases);
    expect(merged.pinning, first.pinning);
    expect(merged.isTitleCollapsed, first.isTitleCollapsed);
    expect(merged.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(merged.isHiddenOnScroll, first.isHiddenOnScroll);
  });

  test('copyWith of FiberScrollEffectFacet sets and clears phases alone', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final changed = first.copyWith(phases: () => const FiberScrollPhases(top: FiberTransitionValues(opacity: 0)));
    final cleared = first.copyWith(phases: () => null);

    // Assert
    expect(changed.phases, const FiberScrollPhases(top: FiberTransitionValues(opacity: 0)));
    expect(changed.parallax, first.parallax);
    expect(changed.pinning, first.pinning);
    expect(changed.isTitleCollapsed, first.isTitleCollapsed);
    expect(changed.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(changed.isHiddenOnScroll, first.isHiddenOnScroll);
    expect(cleared.phases, isNull);
  });

  test('merge of FiberScrollEffectFacet takes phases from the other when it sets it', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );
    final other = const FiberScrollEffectFacet().copyWith(
      phases: () => const FiberScrollPhases(top: FiberTransitionValues(opacity: 0)),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.phases, const FiberScrollPhases(top: FiberTransitionValues(opacity: 0)));
    expect(merged.parallax, first.parallax);
    expect(merged.pinning, first.pinning);
    expect(merged.isTitleCollapsed, first.isTitleCollapsed);
    expect(merged.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(merged.isHiddenOnScroll, first.isHiddenOnScroll);
  });

  test('copyWith of FiberScrollEffectFacet sets and clears pinning alone', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final changed = first.copyWith(pinning: () => FiberPinning.snap);
    final cleared = first.copyWith(pinning: () => null);

    // Assert
    expect(changed.pinning, FiberPinning.snap);
    expect(changed.parallax, first.parallax);
    expect(changed.phases, first.phases);
    expect(changed.isTitleCollapsed, first.isTitleCollapsed);
    expect(changed.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(changed.isHiddenOnScroll, first.isHiddenOnScroll);
    expect(cleared.pinning, isNull);
  });

  test('merge of FiberScrollEffectFacet takes pinning from the other when it sets it', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );
    final other = const FiberScrollEffectFacet().copyWith(pinning: () => FiberPinning.snap);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.pinning, FiberPinning.snap);
    expect(merged.parallax, first.parallax);
    expect(merged.phases, first.phases);
    expect(merged.isTitleCollapsed, first.isTitleCollapsed);
    expect(merged.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(merged.isHiddenOnScroll, first.isHiddenOnScroll);
  });

  test('copyWith of FiberScrollEffectFacet sets and clears isTitleCollapsed alone', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final changed = first.copyWith(isTitleCollapsed: () => false);
    final cleared = first.copyWith(isTitleCollapsed: () => null);

    // Assert
    expect(changed.isTitleCollapsed, false);
    expect(changed.parallax, first.parallax);
    expect(changed.phases, first.phases);
    expect(changed.pinning, first.pinning);
    expect(changed.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(changed.isHiddenOnScroll, first.isHiddenOnScroll);
    expect(cleared.isTitleCollapsed, isNull);
  });

  test('merge of FiberScrollEffectFacet takes isTitleCollapsed from the other when it sets it', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );
    final other = const FiberScrollEffectFacet().copyWith(isTitleCollapsed: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isTitleCollapsed, false);
    expect(merged.parallax, first.parallax);
    expect(merged.phases, first.phases);
    expect(merged.pinning, first.pinning);
    expect(merged.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(merged.isHiddenOnScroll, first.isHiddenOnScroll);
  });

  test('copyWith of FiberScrollEffectFacet sets and clears isStretchedOnOverscroll alone', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final changed = first.copyWith(isStretchedOnOverscroll: () => false);
    final cleared = first.copyWith(isStretchedOnOverscroll: () => null);

    // Assert
    expect(changed.isStretchedOnOverscroll, false);
    expect(changed.parallax, first.parallax);
    expect(changed.phases, first.phases);
    expect(changed.pinning, first.pinning);
    expect(changed.isTitleCollapsed, first.isTitleCollapsed);
    expect(changed.isHiddenOnScroll, first.isHiddenOnScroll);
    expect(cleared.isStretchedOnOverscroll, isNull);
  });

  test('merge of FiberScrollEffectFacet takes isStretchedOnOverscroll from the other when it sets it', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );
    final other = const FiberScrollEffectFacet().copyWith(isStretchedOnOverscroll: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isStretchedOnOverscroll, false);
    expect(merged.parallax, first.parallax);
    expect(merged.phases, first.phases);
    expect(merged.pinning, first.pinning);
    expect(merged.isTitleCollapsed, first.isTitleCollapsed);
    expect(merged.isHiddenOnScroll, first.isHiddenOnScroll);
  });

  test('copyWith of FiberScrollEffectFacet sets and clears isHiddenOnScroll alone', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final changed = first.copyWith(isHiddenOnScroll: () => false);
    final cleared = first.copyWith(isHiddenOnScroll: () => null);

    // Assert
    expect(changed.isHiddenOnScroll, false);
    expect(changed.parallax, first.parallax);
    expect(changed.phases, first.phases);
    expect(changed.pinning, first.pinning);
    expect(changed.isTitleCollapsed, first.isTitleCollapsed);
    expect(changed.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
    expect(cleared.isHiddenOnScroll, isNull);
  });

  test('merge of FiberScrollEffectFacet takes isHiddenOnScroll from the other when it sets it', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );
    final other = const FiberScrollEffectFacet().copyWith(isHiddenOnScroll: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isHiddenOnScroll, false);
    expect(merged.parallax, first.parallax);
    expect(merged.phases, first.phases);
    expect(merged.pinning, first.pinning);
    expect(merged.isTitleCollapsed, first.isTitleCollapsed);
    expect(merged.isStretchedOnOverscroll, first.isStretchedOnOverscroll);
  });

  test('merge of FiberScrollEffectFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberScrollEffectFacet(
      parallax: 1,
      phases: FiberScrollPhases(top: FiberTransitionValues(opacity: 1)),
      pinning: FiberPinning.none,
      isTitleCollapsed: true,
      isStretchedOnOverscroll: true,
      isHiddenOnScroll: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
