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

const Color _gold = Color(0xFFFFC107);

Duration _ms(int milliseconds) => Duration(milliseconds: milliseconds);

void main() {
  test('pop, flip and particles play once, in their own motion', () {
    // Act
    final pop = IconAnimation.pop(duration: _ms(200));
    final flip = IconAnimation.flip(duration: _ms(300));
    final particles = IconAnimation.particles(duration: _ms(400), color: _gold);

    // Assert
    expect(
      <IconMotion>[pop.motion, flip.motion, particles.motion],
      <IconMotion>[IconMotion.pop, IconMotion.flip, IconMotion.particles],
    );
    expect(<bool>[pop.isRepeating, flip.isRepeating, particles.isRepeating], everyElement(isFalse));
    expect(<Duration>[pop.duration, flip.duration, particles.duration], <Duration>[_ms(200), _ms(300), _ms(400)]);
  });

  test('only particles take a color, the others take the one of the icon', () {
    // Act
    final pop = IconAnimation.pop(duration: _ms(200));
    final particles = IconAnimation.particles(duration: _ms(400), color: _gold);

    // Assert
    expect(pop.color, isNull);
    expect(particles.color, _gold);
  });

  test('a pulse repeats only when asked to', () {
    // Act
    final once = IconAnimation.pulse(duration: _ms(500));
    final repeating = IconAnimation.pulse(duration: _ms(500), isRepeating: true);

    // Assert
    expect(once.motion, IconMotion.pulse);
    expect(once.isRepeating, isFalse);
    expect(repeating.isRepeating, isTrue);
    expect(repeating, isNot(once));
  });
}
