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
  test('two FiberPageIndicatorFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    const second = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberPageIndicatorFacet(
        dotSize: Size(2, 2),
        activeDotSize: Size(2, 2),
        dotSpacing: 2,
        dotShape: FiberPillShape(),
        dotFill: FiberStates<FiberFill>.all(FiberFill.none()),
        effect: FiberPageIndicatorEffect.slide,
        maxVisibleDots: 2,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears dotSize alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(dotSize: () => const Size(2, 2));
    final cleared = first.copyWith(dotSize: () => null);

    // Assert
    expect(changed.dotSize, const Size(2, 2));
    expect(changed.activeDotSize, first.activeDotSize);
    expect(changed.dotSpacing, first.dotSpacing);
    expect(changed.dotShape, first.dotShape);
    expect(changed.dotFill, first.dotFill);
    expect(changed.effect, first.effect);
    expect(changed.maxVisibleDots, first.maxVisibleDots);
    expect(cleared.dotSize, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes dotSize from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(dotSize: () => const Size(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dotSize, const Size(2, 2));
    expect(merged.activeDotSize, first.activeDotSize);
    expect(merged.dotSpacing, first.dotSpacing);
    expect(merged.dotShape, first.dotShape);
    expect(merged.dotFill, first.dotFill);
    expect(merged.effect, first.effect);
    expect(merged.maxVisibleDots, first.maxVisibleDots);
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears activeDotSize alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(activeDotSize: () => const Size(2, 2));
    final cleared = first.copyWith(activeDotSize: () => null);

    // Assert
    expect(changed.activeDotSize, const Size(2, 2));
    expect(changed.dotSize, first.dotSize);
    expect(changed.dotSpacing, first.dotSpacing);
    expect(changed.dotShape, first.dotShape);
    expect(changed.dotFill, first.dotFill);
    expect(changed.effect, first.effect);
    expect(changed.maxVisibleDots, first.maxVisibleDots);
    expect(cleared.activeDotSize, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes activeDotSize from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(activeDotSize: () => const Size(2, 2));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.activeDotSize, const Size(2, 2));
    expect(merged.dotSize, first.dotSize);
    expect(merged.dotSpacing, first.dotSpacing);
    expect(merged.dotShape, first.dotShape);
    expect(merged.dotFill, first.dotFill);
    expect(merged.effect, first.effect);
    expect(merged.maxVisibleDots, first.maxVisibleDots);
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears dotSpacing alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(dotSpacing: () => 2);
    final cleared = first.copyWith(dotSpacing: () => null);

    // Assert
    expect(changed.dotSpacing, 2);
    expect(changed.dotSize, first.dotSize);
    expect(changed.activeDotSize, first.activeDotSize);
    expect(changed.dotShape, first.dotShape);
    expect(changed.dotFill, first.dotFill);
    expect(changed.effect, first.effect);
    expect(changed.maxVisibleDots, first.maxVisibleDots);
    expect(cleared.dotSpacing, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes dotSpacing from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(dotSpacing: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dotSpacing, 2);
    expect(merged.dotSize, first.dotSize);
    expect(merged.activeDotSize, first.activeDotSize);
    expect(merged.dotShape, first.dotShape);
    expect(merged.dotFill, first.dotFill);
    expect(merged.effect, first.effect);
    expect(merged.maxVisibleDots, first.maxVisibleDots);
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears dotShape alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(dotShape: () => const FiberPillShape());
    final cleared = first.copyWith(dotShape: () => null);

    // Assert
    expect(changed.dotShape, const FiberPillShape());
    expect(changed.dotSize, first.dotSize);
    expect(changed.activeDotSize, first.activeDotSize);
    expect(changed.dotSpacing, first.dotSpacing);
    expect(changed.dotFill, first.dotFill);
    expect(changed.effect, first.effect);
    expect(changed.maxVisibleDots, first.maxVisibleDots);
    expect(cleared.dotShape, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes dotShape from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(dotShape: () => const FiberPillShape());

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dotShape, const FiberPillShape());
    expect(merged.dotSize, first.dotSize);
    expect(merged.activeDotSize, first.activeDotSize);
    expect(merged.dotSpacing, first.dotSpacing);
    expect(merged.dotFill, first.dotFill);
    expect(merged.effect, first.effect);
    expect(merged.maxVisibleDots, first.maxVisibleDots);
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears dotFill alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(dotFill: () => const FiberStates<FiberFill>.all(FiberFill.none()));
    final cleared = first.copyWith(dotFill: () => null);

    // Assert
    expect(changed.dotFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(changed.dotSize, first.dotSize);
    expect(changed.activeDotSize, first.activeDotSize);
    expect(changed.dotSpacing, first.dotSpacing);
    expect(changed.dotShape, first.dotShape);
    expect(changed.effect, first.effect);
    expect(changed.maxVisibleDots, first.maxVisibleDots);
    expect(cleared.dotFill, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes dotFill from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(
      dotFill: () => const FiberStates<FiberFill>.all(FiberFill.none()),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.dotFill, const FiberStates<FiberFill>.all(FiberFill.none()));
    expect(merged.dotSize, first.dotSize);
    expect(merged.activeDotSize, first.activeDotSize);
    expect(merged.dotSpacing, first.dotSpacing);
    expect(merged.dotShape, first.dotShape);
    expect(merged.effect, first.effect);
    expect(merged.maxVisibleDots, first.maxVisibleDots);
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears effect alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(effect: () => FiberPageIndicatorEffect.slide);
    final cleared = first.copyWith(effect: () => null);

    // Assert
    expect(changed.effect, FiberPageIndicatorEffect.slide);
    expect(changed.dotSize, first.dotSize);
    expect(changed.activeDotSize, first.activeDotSize);
    expect(changed.dotSpacing, first.dotSpacing);
    expect(changed.dotShape, first.dotShape);
    expect(changed.dotFill, first.dotFill);
    expect(changed.maxVisibleDots, first.maxVisibleDots);
    expect(cleared.effect, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes effect from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(effect: () => FiberPageIndicatorEffect.slide);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effect, FiberPageIndicatorEffect.slide);
    expect(merged.dotSize, first.dotSize);
    expect(merged.activeDotSize, first.activeDotSize);
    expect(merged.dotSpacing, first.dotSpacing);
    expect(merged.dotShape, first.dotShape);
    expect(merged.dotFill, first.dotFill);
    expect(merged.maxVisibleDots, first.maxVisibleDots);
  });

  test('copyWith of FiberPageIndicatorFacet sets and clears maxVisibleDots alone', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final changed = first.copyWith(maxVisibleDots: () => 2);
    final cleared = first.copyWith(maxVisibleDots: () => null);

    // Assert
    expect(changed.maxVisibleDots, 2);
    expect(changed.dotSize, first.dotSize);
    expect(changed.activeDotSize, first.activeDotSize);
    expect(changed.dotSpacing, first.dotSpacing);
    expect(changed.dotShape, first.dotShape);
    expect(changed.dotFill, first.dotFill);
    expect(changed.effect, first.effect);
    expect(cleared.maxVisibleDots, isNull);
  });

  test('merge of FiberPageIndicatorFacet takes maxVisibleDots from the other when it sets it', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );
    final other = const FiberPageIndicatorFacet().copyWith(maxVisibleDots: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.maxVisibleDots, 2);
    expect(merged.dotSize, first.dotSize);
    expect(merged.activeDotSize, first.activeDotSize);
    expect(merged.dotSpacing, first.dotSpacing);
    expect(merged.dotShape, first.dotShape);
    expect(merged.dotFill, first.dotFill);
    expect(merged.effect, first.effect);
  });

  test('merge of FiberPageIndicatorFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberPageIndicatorFacet(
      dotSize: Size(1, 1),
      activeDotSize: Size(1, 1),
      dotSpacing: 1,
      dotShape: FiberRectangleShape(),
      dotFill: FiberStates<FiberFill>.all(FiberFill.color(Color(0xFF000001))),
      effect: FiberPageIndicatorEffect.worm,
      maxVisibleDots: 1,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
