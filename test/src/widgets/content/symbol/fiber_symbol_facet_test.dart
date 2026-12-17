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
  test('two FiberSymbolFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Act
    const second = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSymbolFacet(
        effect: FiberSymbolEffect.drawOff,
        effectTrigger: FiberSymbolTrigger.onPress,
        repeatCount: 2,
        variant: FiberSymbolVariant.slash,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSymbolFacet sets and clears effect alone', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Act
    final changed = first.copyWith(effect: () => FiberSymbolEffect.drawOff);
    final cleared = first.copyWith(effect: () => null);

    // Assert
    expect(changed.effect, FiberSymbolEffect.drawOff);
    expect(changed.effectTrigger, first.effectTrigger);
    expect(changed.repeatCount, first.repeatCount);
    expect(changed.variant, first.variant);
    expect(cleared.effect, isNull);
  });

  test('merge of FiberSymbolFacet takes effect from the other when it sets it', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );
    final other = const FiberSymbolFacet().copyWith(effect: () => FiberSymbolEffect.drawOff);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effect, FiberSymbolEffect.drawOff);
    expect(merged.effectTrigger, first.effectTrigger);
    expect(merged.repeatCount, first.repeatCount);
    expect(merged.variant, first.variant);
  });

  test('copyWith of FiberSymbolFacet sets and clears effectTrigger alone', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Act
    final changed = first.copyWith(effectTrigger: () => FiberSymbolTrigger.onPress);
    final cleared = first.copyWith(effectTrigger: () => null);

    // Assert
    expect(changed.effectTrigger, FiberSymbolTrigger.onPress);
    expect(changed.effect, first.effect);
    expect(changed.repeatCount, first.repeatCount);
    expect(changed.variant, first.variant);
    expect(cleared.effectTrigger, isNull);
  });

  test('merge of FiberSymbolFacet takes effectTrigger from the other when it sets it', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );
    final other = const FiberSymbolFacet().copyWith(effectTrigger: () => FiberSymbolTrigger.onPress);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effectTrigger, FiberSymbolTrigger.onPress);
    expect(merged.effect, first.effect);
    expect(merged.repeatCount, first.repeatCount);
    expect(merged.variant, first.variant);
  });

  test('copyWith of FiberSymbolFacet sets and clears repeatCount alone', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Act
    final changed = first.copyWith(repeatCount: () => 2);
    final cleared = first.copyWith(repeatCount: () => null);

    // Assert
    expect(changed.repeatCount, 2);
    expect(changed.effect, first.effect);
    expect(changed.effectTrigger, first.effectTrigger);
    expect(changed.variant, first.variant);
    expect(cleared.repeatCount, isNull);
  });

  test('merge of FiberSymbolFacet takes repeatCount from the other when it sets it', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );
    final other = const FiberSymbolFacet().copyWith(repeatCount: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.repeatCount, 2);
    expect(merged.effect, first.effect);
    expect(merged.effectTrigger, first.effectTrigger);
    expect(merged.variant, first.variant);
  });

  test('copyWith of FiberSymbolFacet sets and clears variant alone', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Act
    final changed = first.copyWith(variant: () => FiberSymbolVariant.slash);
    final cleared = first.copyWith(variant: () => null);

    // Assert
    expect(changed.variant, FiberSymbolVariant.slash);
    expect(changed.effect, first.effect);
    expect(changed.effectTrigger, first.effectTrigger);
    expect(changed.repeatCount, first.repeatCount);
    expect(cleared.variant, isNull);
  });

  test('merge of FiberSymbolFacet takes variant from the other when it sets it', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );
    final other = const FiberSymbolFacet().copyWith(variant: () => FiberSymbolVariant.slash);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.variant, FiberSymbolVariant.slash);
    expect(merged.effect, first.effect);
    expect(merged.effectTrigger, first.effectTrigger);
    expect(merged.repeatCount, first.repeatCount);
  });

  test('merge of FiberSymbolFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSymbolFacet(
      effect: FiberSymbolEffect.bounce,
      effectTrigger: FiberSymbolTrigger.onAppear,
      repeatCount: 1,
      variant: FiberSymbolVariant.none,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
