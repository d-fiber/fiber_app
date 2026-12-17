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
  test('two SoundRule with the same values are equal, and differ once one value differs', () {
    // Arrange
    const first = SoundRule(trigger: SoundTrigger.tap, sound: SoundRef.system(SystemSoundKind.click));

    // Act
    const second = SoundRule(trigger: SoundTrigger.tap, sound: SoundRef.system(SystemSoundKind.click));

    // Assert
    expect(second, first);
    expect(second.hashCode, first.hashCode);
    expect(const SoundRule(trigger: SoundTrigger.dismiss, sound: SoundRef.asset('b')), isNot(first));
  });

  test('copyWith of SoundRule changes trigger alone', () {
    // Arrange
    const first = SoundRule(trigger: SoundTrigger.tap, sound: SoundRef.system(SystemSoundKind.click));

    // Act
    final changed = first.copyWith(trigger: SoundTrigger.dismiss);

    // Assert
    expect(changed.trigger, SoundTrigger.dismiss);
    expect(changed.sound, first.sound);
  });

  test('copyWith of SoundRule changes sound alone', () {
    // Arrange
    const first = SoundRule(trigger: SoundTrigger.tap, sound: SoundRef.system(SystemSoundKind.click));

    // Act
    final changed = first.copyWith(sound: const SoundRef.asset('b'));

    // Assert
    expect(changed.sound, const SoundRef.asset('b'));
    expect(changed.trigger, first.trigger);
  });

  test('merge of SoundRule keeps every value when the other is null or sets none', () {
    // Arrange
    const first = SoundRule(trigger: SoundTrigger.tap, sound: SoundRef.system(SystemSoundKind.click));

    // Act
    final merged = first.merge(null);
    final copied = first.copyWith();

    // Assert
    expect(merged, first);
    expect(copied, first);
  });
}
