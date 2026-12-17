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
  test('two FiberHapticsFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Act
    const second = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberHapticsFacet(
        rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.heavy)],
        sound: FiberSoundRef.asset('b'),
        minInterval: Duration(milliseconds: 200),
        pattern: FiberHapticPattern(
          events: <FiberHapticEvent>[FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.light)],
        ),
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberHapticsFacet sets and clears rules alone', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Act
    final changed = first.copyWith(
      rules: () => const <FiberHapticRule>[
        FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.heavy),
      ],
    );
    final cleared = first.copyWith(rules: () => null);

    // Assert
    expect(changed.rules, const <FiberHapticRule>[
      FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.heavy),
    ]);
    expect(changed.sound, first.sound);
    expect(changed.minInterval, first.minInterval);
    expect(changed.pattern, first.pattern);
    expect(cleared.rules, isNull);
  });

  test('merge of FiberHapticsFacet takes rules from the other when it sets it', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );
    final other = const FiberHapticsFacet().copyWith(
      rules: () => const <FiberHapticRule>[
        FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.heavy),
      ],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rules, const <FiberHapticRule>[
      FiberHapticRule(trigger: FiberHapticTrigger.longPress, kind: FiberHapticKind.heavy),
    ]);
    expect(merged.sound, first.sound);
    expect(merged.minInterval, first.minInterval);
    expect(merged.pattern, first.pattern);
  });

  test('copyWith of FiberHapticsFacet sets and clears sound alone', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Act
    final changed = first.copyWith(sound: () => const FiberSoundRef.asset('b'));
    final cleared = first.copyWith(sound: () => null);

    // Assert
    expect(changed.sound, const FiberSoundRef.asset('b'));
    expect(changed.rules, first.rules);
    expect(changed.minInterval, first.minInterval);
    expect(changed.pattern, first.pattern);
    expect(cleared.sound, isNull);
  });

  test('merge of FiberHapticsFacet takes sound from the other when it sets it', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );
    final other = const FiberHapticsFacet().copyWith(sound: () => const FiberSoundRef.asset('b'));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.sound, const FiberSoundRef.asset('b'));
    expect(merged.rules, first.rules);
    expect(merged.minInterval, first.minInterval);
    expect(merged.pattern, first.pattern);
  });

  test('copyWith of FiberHapticsFacet sets and clears minInterval alone', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Act
    final changed = first.copyWith(minInterval: () => const Duration(milliseconds: 200));
    final cleared = first.copyWith(minInterval: () => null);

    // Assert
    expect(changed.minInterval, const Duration(milliseconds: 200));
    expect(changed.rules, first.rules);
    expect(changed.sound, first.sound);
    expect(changed.pattern, first.pattern);
    expect(cleared.minInterval, isNull);
  });

  test('merge of FiberHapticsFacet takes minInterval from the other when it sets it', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );
    final other = const FiberHapticsFacet().copyWith(minInterval: () => const Duration(milliseconds: 200));

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.minInterval, const Duration(milliseconds: 200));
    expect(merged.rules, first.rules);
    expect(merged.sound, first.sound);
    expect(merged.pattern, first.pattern);
  });

  test('copyWith of FiberHapticsFacet sets and clears pattern alone', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Act
    final changed = first.copyWith(
      pattern: () => const FiberHapticPattern(
        events: <FiberHapticEvent>[FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.light)],
      ),
    );
    final cleared = first.copyWith(pattern: () => null);

    // Assert
    expect(
      changed.pattern,
      const FiberHapticPattern(
        events: <FiberHapticEvent>[FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.light)],
      ),
    );
    expect(changed.rules, first.rules);
    expect(changed.sound, first.sound);
    expect(changed.minInterval, first.minInterval);
    expect(cleared.pattern, isNull);
  });

  test('merge of FiberHapticsFacet takes pattern from the other when it sets it', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );
    final other = const FiberHapticsFacet().copyWith(
      pattern: () => const FiberHapticPattern(
        events: <FiberHapticEvent>[FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.light)],
      ),
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(
      merged.pattern,
      const FiberHapticPattern(
        events: <FiberHapticEvent>[FiberHapticEvent(time: Duration.zero, kind: FiberHapticKind.light)],
      ),
    );
    expect(merged.rules, first.rules);
    expect(merged.sound, first.sound);
    expect(merged.minInterval, first.minInterval);
  });

  test('merge of FiberHapticsFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberHapticsFacet(
      rules: <FiberHapticRule>[FiberHapticRule(trigger: FiberHapticTrigger.tap, kind: FiberHapticKind.light)],
      sound: FiberSoundRef.system(FiberSystemSound.click),
      minInterval: Duration(milliseconds: 100),
      pattern: FiberHapticPattern(events: <FiberHapticEvent>[]),
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
