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
  test('two FiberStateEventRule with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Act
    const second = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberStateEventRule(
        event: FiberStateEvent.disappearing,
        effect: FiberStateEventEffect.checkmark,
        haptic: FiberHapticKind.pathComplete,
        sound: FiberSoundRef.asset('b'),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberStateEventRule changes event alone', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Act
    final changed = first.copyWith(event: FiberStateEvent.disappearing);

    // Assert
    expect(changed.event, FiberStateEvent.disappearing);
    expect(changed.effect, first.effect);
    expect(changed.haptic, first.haptic);
    expect(changed.sound, first.sound);
  });

  test('copyWith of FiberStateEventRule sets and clears effect alone', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Act
    final changed = first.copyWith(effect: () => FiberStateEventEffect.checkmark);
    final cleared = first.copyWith(effect: () => null);

    // Assert
    expect(changed.effect, FiberStateEventEffect.checkmark);
    expect(changed.event, first.event);
    expect(changed.haptic, first.haptic);
    expect(changed.sound, first.sound);
    expect(cleared.effect, isNull);
  });

  test('merge of FiberStateEventRule takes effect from the other when it sets it', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );
    final other = const FiberStateEventRule(event: FiberStateEvent.enteredError)
        .copyWith(effect: () => FiberStateEventEffect.checkmark);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.effect, FiberStateEventEffect.checkmark);
    expect(merged.event, first.event);
    expect(merged.haptic, first.haptic);
    expect(merged.sound, first.sound);
  });

  test('copyWith of FiberStateEventRule sets and clears haptic alone', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Act
    final changed = first.copyWith(haptic: () => FiberHapticKind.pathComplete);
    final cleared = first.copyWith(haptic: () => null);

    // Assert
    expect(changed.haptic, FiberHapticKind.pathComplete);
    expect(changed.event, first.event);
    expect(changed.effect, first.effect);
    expect(changed.sound, first.sound);
    expect(cleared.haptic, isNull);
  });

  test('merge of FiberStateEventRule takes haptic from the other when it sets it', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );
    final other = const FiberStateEventRule(event: FiberStateEvent.enteredError)
        .copyWith(haptic: () => FiberHapticKind.pathComplete);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.haptic, FiberHapticKind.pathComplete);
    expect(merged.event, first.event);
    expect(merged.effect, first.effect);
    expect(merged.sound, first.sound);
  });

  test('copyWith of FiberStateEventRule sets and clears sound alone', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Act
    final changed = first.copyWith(sound: () => const FiberSoundRef.asset('b'));
    final cleared = first.copyWith(sound: () => null);

    // Assert
    expect(changed.sound, const FiberSoundRef.asset('b'));
    expect(changed.event, first.event);
    expect(changed.effect, first.effect);
    expect(changed.haptic, first.haptic);
    expect(cleared.sound, isNull);
  });

  test('merge of FiberStateEventRule takes sound from the other when it sets it', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );
    final other = const FiberStateEventRule(event: FiberStateEvent.enteredError)
        .copyWith(sound: () => const FiberSoundRef.asset('b'));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sound, const FiberSoundRef.asset('b'));
    expect(merged.event, first.event);
    expect(merged.effect, first.effect);
    expect(merged.haptic, first.haptic);
  });

  test('merge of FiberStateEventRule keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberStateEventRule(
      event: FiberStateEvent.enteredError,
      effect: FiberStateEventEffect.shake,
      haptic: FiberHapticKind.light,
      sound: FiberSoundRef.system(FiberSystemSound.click),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
