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

const ThemeColor _brand = ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8));

void main() {
  test('a mobile control is 48 pixels on Android and 44 on iOS, with no pointer', () {
    // Arrange
    const interaction = MobileInteraction();

    // Act
    final android = interaction.resolve(platform: FiberPlatform.android, darkness: 0, brand: _brand);
    final ios = interaction.resolve(platform: FiberPlatform.ios, darkness: 0, brand: _brand);

    // Assert
    expect(android.minTarget, 48);
    expect(ios.minTarget, 44);
    expect(android.hasPointer, isFalse);
    expect(android.scrollbarThickness, 4);
  });

  test('a desktop control is denser and answers the pointer', () {
    // Arrange
    const interaction = DesktopInteraction();

    // Act
    final macos = interaction.resolve(platform: FiberPlatform.macos, darkness: 0, brand: _brand);
    final windows = interaction.resolve(platform: FiberPlatform.windows, darkness: 0, brand: _brand);

    // Assert
    expect(macos.minTarget, 28);
    expect(windows.minTarget, 32);
    expect(windows.hasPointer, isTrue);
    expect(windows.scrollbarThickness, 8);
  });

  test('a web control is 40 pixels in every browser', () {
    // Arrange
    const interaction = WebInteraction();

    // Act
    final targets = {
      for (final platform in FiberPlatform.values)
        interaction.resolve(platform: platform, darkness: 0, brand: _brand).minTarget,
    };

    // Assert
    expect(targets, <double>{40});
  });

  test('fades the color of the brand over a pressed, hovered or focused control', () {
    // Arrange
    const interaction = DesktopInteraction();

    // Act
    final dark = interaction.resolve(platform: FiberPlatform.linux, darkness: 1, brand: _brand);

    // Assert
    expect(dark.pressed, _brand.withOpacity(0.16).dark);
    expect(dark.hovered, _brand.withOpacity(0.08).dark);
    expect(dark.focused, _brand.withOpacity(0.12).dark);
  });

  test('keeps a color that is given', () {
    // Arrange
    const interaction = WebInteraction(hovered: ThemeColor.both(Color(0x14000000)));

    // Act
    final resolved = interaction.resolve(platform: FiberPlatform.windows, darkness: 1, brand: _brand);

    // Assert
    expect(resolved.hovered, const Color(0x14000000));
  });
}
