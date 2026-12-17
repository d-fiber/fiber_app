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
  test('merge of a rule whose fields are all required takes every field of the other', () {
    // Arrange
    const sound = FiberSoundRule(trigger: FiberSoundTrigger.tap, sound: FiberSoundRef.asset('a'));
    const other = FiberSoundRule(trigger: FiberSoundTrigger.release, sound: FiberSoundRef.asset('b'));

    // Act
    final merged = sound.merge(other);

    // Assert
    expect(merged, other);
    expect(sound.merge(null), sound);
  });

  test('merge of a script style takes every field of the other', () {
    // Arrange
    const arabic = FiberScriptTextStyle(script: 'Arab', style: TextStyle(height: 1.5));
    const japanese = FiberScriptTextStyle(script: 'Jpan', style: TextStyle(height: 1.6));

    // Act
    final merged = arabic.merge(japanese);

    // Assert
    expect(merged, japanese);
    expect(arabic.merge(null), arabic);
  });
  test('merge of a drag threshold and of a threshold fill takes every field of the other', () {
    // Arrange
    const up = FiberDragThreshold(direction: FiberDragDirection.up, threshold: 0.3);
    const down = FiberDragThreshold(direction: FiberDragDirection.down, threshold: 0.6);
    const low = FiberThresholdFill(threshold: 0.2, fill: FiberFill.color(Color(0xFFFF0000)));
    const high = FiberThresholdFill(threshold: 0.8, fill: FiberFill.color(Color(0xFF00FF00)));

    // Act
    final mergedThreshold = up.merge(down);
    final mergedFill = low.merge(high);

    // Assert
    expect(mergedThreshold, down);
    expect(up.merge(null), up);
    expect(mergedFill, high);
    expect(low.merge(null), low);
  });

  test('an image placeholder built at run time equals its constant twin', () {
    // Arrange
    final size = <double>[24].first;

    // Act
    final placeholder = FiberIconPlaceholder(size: size);
    const build = FiberNoPlaceholder.new;

    // Assert
    expect(placeholder, const FiberIconPlaceholder(size: 24));
    expect(build(), const FiberNoPlaceholder());
  });
}
