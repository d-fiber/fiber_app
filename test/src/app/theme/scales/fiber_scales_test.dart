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

import 'package:fiber_app/src/app/theme/layout/fiber_layout.dart';
import 'package:fiber_app/src/app/theme/scales/standard_durations.dart';
import 'package:fiber_app/src/app/theme/transitions/standard_transitions.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/theme_values.dart';

final class _Durations extends StandardDurations {
  const _Durations();

  Duration get fast => const Duration(milliseconds: 220);

  Duration get splash => const Duration(milliseconds: 1200);
}

final class _Spacing extends TestSpacing {
  const _Spacing();

  double get gutter => 12;
}

final class _Layout extends FiberLayout {
  const _Layout();

  EdgeInsets get page => const EdgeInsets.all(20);

  EdgeInsets get content => const EdgeInsets.symmetric(horizontal: 10);
}

final class _Radii extends TestRadii {
  const _Radii();

  @override
  double get medium => 12;

  double get avatar => 20;
}

void main() {
  test('the standard theme changes mode in 300 milliseconds', () {
    // Act
    const transitions = StandardTransitions();

    // Assert
    expect(transitions.themeChange.duration, const Duration(milliseconds: 300));
  });

  test('reads the values an app adds next to those it changes', () {
    // Act
    const durations = _Durations();
    const spacing = _Spacing();
    const radii = _Radii();
    const layout = _Layout();

    // Assert
    expect(durations.splash, const Duration(milliseconds: 1200));
    expect(durations.fast, const Duration(milliseconds: 220));
    expect(spacing.gutter, 12);
    expect(radii.avatar, 20);
    expect(radii.medium, 12);
    expect(layout.page, const EdgeInsets.all(20));
    expect(layout.content, const EdgeInsets.symmetric(horizontal: 10));
  });
}
