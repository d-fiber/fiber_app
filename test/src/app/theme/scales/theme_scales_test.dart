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
  test('the space around a screen is the medium one unless given', () {
    // Act
    const spacing = ThemeSpacing(medium: 20);

    // Assert
    expect(spacing.page, 20);
    expect(const ThemeSpacing(page: 12).page, 12);
    expect(const ThemeSpacing().small, 8);
  });

  test('the change of mode takes the slow duration unless given', () {
    // Act
    const durations = ThemeDurations(slow: Duration(milliseconds: 600));

    // Assert
    expect(durations.themeChange, const Duration(milliseconds: 600));
    expect(const ThemeDurations(themeChange: Duration.zero).themeChange, Duration.zero);
  });

  test('every radius has a default', () {
    // Act
    const radii = ThemeRadii(medium: 12);

    // Assert
    expect(radii.small, 4);
    expect(radii.medium, 12);
    expect(radii.large, 16);
  });
}
