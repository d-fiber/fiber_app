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

import 'package:fiber_app/theme/mobile.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Durations extends ThemeDurations {
  const _Durations();

  @override
  Duration get d250 => const Duration(milliseconds: 220);

  Duration get splash => const Duration(milliseconds: 1200);
}

final class _InstantDurations extends ThemeDurations {
  const _InstantDurations();

  @override
  Duration get themeChange => Duration.zero;
}

final class _Spacing extends ThemeSpacing {
  const _Spacing();

  @override
  double get pagePadding => 20;

  double get gutter => 12;
}

final class _Radii extends ThemeRadii {
  const _Radii();

  @override
  double get medium => 12;

  double get avatar => 20;
}

void main() {
  test('names each duration after its length, with the change of mode at 300 milliseconds', () {
    // Act
    const durations = ThemeDurations();

    // Assert
    expect(
      [
        for (final duration in <Duration>[
          durations.d50,
          durations.d100,
          durations.d200,
          durations.d250,
          durations.d300,
          durations.d500,
          durations.d1000,
          durations.d1500,
        ])
          duration.inMilliseconds,
      ],
      <int>[50, 100, 200, 250, 300, 500, 1000, 1500],
    );
    expect(durations.themeChange, const Duration(milliseconds: 300));
  });

  test('keeps a change of mode the app overrides, even none', () {
    // Act
    const durations = _InstantDurations();

    // Assert
    expect(durations.themeChange, Duration.zero);
  });

  test('gives every space its default, from size0 to size64 and the paddings', () {
    // Act
    const spacing = ThemeSpacing();

    // Assert
    expect(
      <double>[
        spacing.size0,
        spacing.size4,
        spacing.size8,
        spacing.size12,
        spacing.size16,
        spacing.size24,
        spacing.size32,
        spacing.size40,
        spacing.size64,
        spacing.padding,
        spacing.pagePadding,
      ],
      <double>[0, 4, 8, 12, 16, 24, 32, 40, 64, 10, 16],
    );
  });

  test('gives every radius its default', () {
    // Act
    const radii = ThemeRadii();

    // Assert
    expect(<double>[radii.small, radii.medium, radii.large, radii.full], <double>[4, 8, 16, 999]);
  });

  test('reads the values an app adds next to those it changes', () {
    // Act
    const durations = _Durations();
    const spacing = _Spacing();
    const radii = _Radii();

    // Assert
    expect(durations.splash, const Duration(milliseconds: 1200));
    expect(durations.d250, const Duration(milliseconds: 220));
    expect(spacing.gutter, 12);
    expect(spacing.pagePadding, 20);
    expect(radii.avatar, 20);
    expect(radii.medium, 12);
  });
}
