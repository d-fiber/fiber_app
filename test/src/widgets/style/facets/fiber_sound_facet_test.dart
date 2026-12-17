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
  test('two FiberSoundFacet with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );

    // Act
    const second = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(
      const FiberSoundFacet(
        rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.release, sound: FiberSoundRef.asset('b'))],
        volume: 2,
        isSilentModeRespected: false,
      ),
      isNot(first),
    );
  });

  test('copyWith of FiberSoundFacet sets and clears rules alone', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );

    // Act
    final changed = first.copyWith(
      rules: () => const <FiberSoundRule>[
        FiberSoundRule(trigger: FiberSoundTrigger.release, sound: FiberSoundRef.asset('b')),
      ],
    );
    final cleared = first.copyWith(rules: () => null);

    // Assert
    expect(changed.rules, const <FiberSoundRule>[
      FiberSoundRule(trigger: FiberSoundTrigger.release, sound: FiberSoundRef.asset('b')),
    ]);
    expect(changed.volume, first.volume);
    expect(changed.isSilentModeRespected, first.isSilentModeRespected);
    expect(cleared.rules, isNull);
  });

  test('merge of FiberSoundFacet takes rules from the other when it sets it', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );
    final other = const FiberSoundFacet().copyWith(
      rules: () => const <FiberSoundRule>[
        FiberSoundRule(trigger: FiberSoundTrigger.release, sound: FiberSoundRef.asset('b')),
      ],
    );

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.rules, const <FiberSoundRule>[
      FiberSoundRule(trigger: FiberSoundTrigger.release, sound: FiberSoundRef.asset('b')),
    ]);
    expect(merged.volume, first.volume);
    expect(merged.isSilentModeRespected, first.isSilentModeRespected);
  });

  test('copyWith of FiberSoundFacet sets and clears volume alone', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );

    // Act
    final changed = first.copyWith(volume: () => 2);
    final cleared = first.copyWith(volume: () => null);

    // Assert
    expect(changed.volume, 2);
    expect(changed.rules, first.rules);
    expect(changed.isSilentModeRespected, first.isSilentModeRespected);
    expect(cleared.volume, isNull);
  });

  test('merge of FiberSoundFacet takes volume from the other when it sets it', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );
    final other = const FiberSoundFacet().copyWith(volume: () => 2);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.volume, 2);
    expect(merged.rules, first.rules);
    expect(merged.isSilentModeRespected, first.isSilentModeRespected);
  });

  test('copyWith of FiberSoundFacet sets and clears isSilentModeRespected alone', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );

    // Act
    final changed = first.copyWith(isSilentModeRespected: () => false);
    final cleared = first.copyWith(isSilentModeRespected: () => null);

    // Assert
    expect(changed.isSilentModeRespected, false);
    expect(changed.rules, first.rules);
    expect(changed.volume, first.volume);
    expect(cleared.isSilentModeRespected, isNull);
  });

  test('merge of FiberSoundFacet takes isSilentModeRespected from the other when it sets it', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );
    final other = const FiberSoundFacet().copyWith(isSilentModeRespected: () => false);

    // Act
    final merged = first.merge(other);

    // Assert
    expect(merged.isSilentModeRespected, false);
    expect(merged.rules, first.rules);
    expect(merged.volume, first.volume);
  });

  test('merge of FiberSoundFacet keeps every value when the other is null or sets none', () {
    // Arrange
    const first = FiberSoundFacet(
      rules: <FiberSoundRule>[FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'))],
      volume: 1,
      isSilentModeRespected: true,
    );

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
