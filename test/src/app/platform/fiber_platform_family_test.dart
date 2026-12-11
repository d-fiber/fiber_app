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
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the phones are mobile and the computers desktop', () {
    // Act
    final families = [for (final platform in FiberPlatform.values) FiberPlatformFamily.of(platform)];

    // Assert
    expect(families, [
      FiberPlatformFamily.mobile,
      FiberPlatformFamily.mobile,
      FiberPlatformFamily.desktop,
      FiberPlatformFamily.desktop,
      FiberPlatformFamily.desktop,
    ]);
  });

  test('each family lists its systems, the web all of them', () {
    // Act
    final mobile = FiberPlatformFamily.mobile.platforms;

    // Assert
    expect(mobile, [FiberPlatform.android, FiberPlatform.ios]);
    expect(FiberPlatformFamily.desktop.platforms, [FiberPlatform.macos, FiberPlatform.windows, FiberPlatform.linux]);
    expect(FiberPlatformFamily.web.platforms, FiberPlatform.values);
  });

  test('each family gives the smallest control its systems ask for, and says whether it points', () {
    // Act
    final targets = [
      for (final family in FiberPlatformFamily.values)
        [for (final platform in FiberPlatform.values) family.minTargetOn(platform)],
    ];

    // Assert
    expect(targets, [
      [48, 44, 44, 48, 48],
      [32, 28, 28, 32, 32],
      [40, 40, 40, 40, 40],
    ]);
    expect([for (final family in FiberPlatformFamily.values) family.isPointerUsed], [false, true, true]);
  });

  testWidgets('outside a browser, the family follows the system', (tester) async {
    // Act
    final family = FiberPlatformFamily.current;

    // Assert
    expect(family, FiberPlatformFamily.desktop);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
