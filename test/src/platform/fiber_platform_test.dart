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
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FiberPlatform', () {
    test('maps each platform of Flutter to its system', () {
      // Arrange
      const expected = <TargetPlatform, FiberPlatform>{
        TargetPlatform.android: FiberPlatform.android,
        TargetPlatform.fuchsia: FiberPlatform.android,
        TargetPlatform.iOS: FiberPlatform.ios,
        TargetPlatform.macOS: FiberPlatform.macos,
        TargetPlatform.windows: FiberPlatform.windows,
        TargetPlatform.linux: FiberPlatform.linux,
      };

      // Act
      final mapped = <TargetPlatform, FiberPlatform>{
        for (final target in TargetPlatform.values)
          target: FiberPlatform.of(target),
      };

      // Assert
      expect(mapped, expected);
    });

    test('gives back the platform of Flutter it came from', () {
      // Arrange
      const platforms = FiberPlatform.values;

      // Act
      final roundTrip = <FiberPlatform>[
        for (final platform in platforms) FiberPlatform.of(platform.target),
      ];

      // Assert
      expect(roundTrip, platforms);
    });

    testWidgets('reads the device it runs on', (tester) async {
      // Arrange
      final expected = FiberPlatform.of(defaultTargetPlatform);

      // Act
      final current = FiberPlatform.current;

      // Assert
      expect(current, expected);
    }, variant: TargetPlatformVariant.all());

    test('tells the computers from the phones', () {
      // Arrange
      const platforms = FiberPlatform.values;

      // Act
      final desktops = platforms.where((platform) => platform.isDesktop);

      // Assert
      expect(desktops, <FiberPlatform>[
        FiberPlatform.macos,
        FiberPlatform.windows,
        FiberPlatform.linux,
      ]);
    });

    test('tells the systems of Apple from the others', () {
      // Arrange
      const platforms = FiberPlatform.values;

      // Act
      final apple = platforms.where((platform) => platform.isApple);

      // Assert
      expect(apple, <FiberPlatform>[FiberPlatform.ios, FiberPlatform.macos]);
    });
  });
}
