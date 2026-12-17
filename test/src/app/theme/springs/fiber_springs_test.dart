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
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:fiber_app/src/app/theme/springs/standard_springs.dart';
import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Springs extends StandardSprings {
  const _Springs();

  @override
  FiberSpringMotion get slowEffects => const FiberSpringMotion(duration: Duration(seconds: 1));
}

void main() {
  test('of gives the spring of each token', () {
    // Arrange
    const springs = StandardSprings();

    // Act
    final spatial = <FiberSpringMotion>[for (final token in FiberSpringToken.values) springs.of(token)];

    // Assert
    expect(spatial, <FiberSpringMotion>[
      springs.fastSpatial,
      springs.defaultSpatial,
      springs.slowSpatial,
      springs.fastEffects,
      springs.defaultEffects,
      springs.slowEffects,
    ]);
    expect(springs.fastSpatial.bounce, 0.1);
    expect(springs.slowEffects.bounce, 0);
    expect(springs.fastSpatial.duration! < springs.slowSpatial.duration!, isTrue);
  });

  test('the shown theme gives the springs of its theme, the standard ones without one', () {
    // Arrange
    addTearDown(ShownTheme.current.reset);
    final standard = ShownTheme.current.springs;

    // Act
    ShownTheme.current.theme = FiberTheme.standard;
    final ofStandardTheme = ShownTheme.current.springs;

    // Assert
    expect(standard, isA<StandardSprings>());
    expect(ofStandardTheme.of(FiberSpringToken.slowEffects), const StandardSprings().slowEffects);
    expect(const _Springs().of(FiberSpringToken.slowEffects).duration, const Duration(seconds: 1));
  });
}
