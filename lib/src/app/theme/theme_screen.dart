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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:fiber_app/src/app/theme/colors/theme_color.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The screen a theme is shown on: its light or dark mode, and the system
/// the app runs on.
///
/// The colors and the interaction of a theme change with the screen, so the
/// theme builds them for the one it shows, again each time the mode
/// changes. That is why the colors and the interaction of an app take a
/// screen and hand it to their parent class, which reads each color in the
/// right mode:
///
/// ```dart
/// final class AppColors extends ThemeColors {
///   const AppColors(super.screen)
///     : super(
///         action: const ActionColors(primary: ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8))),
///         background: const BackgroundColors(primary: ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120))),
///         text: const TextColors(primary: ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9))),
///       );
/// }
/// ```
///
/// An app never builds a screen: `FiberApp` does, and gives it to the
/// constructor named in the theme, such as `colors: AppColors.new`.
final class ThemeScreen {
  /// The system the app runs on, such as iOS.
  final FiberPlatform platform;

  final double _darkness;
  final ThemeColor _brand;

  /// The screen [darkness] of the way from the light mode, 0, to the dark
  /// mode, 1, on [platform], for an app whose brand is [brand].
  @internal
  const ThemeScreen({
    required this._darkness,
    required this.platform,
    this._brand = const ThemeColor.both(Color(0xFF000000)),
  });

  /// Whether the screen shows the dark colors, past the middle of the
  /// animation when the mode changes.
  bool get isDark => _darkness >= 0.5;

  /// How far the screen is from the light mode, 0, to the dark mode, 1.
  @internal
  double get darkness => _darkness;

  /// The color of the brand, from which the interaction fades the colors of
  /// a pressed, hovered or focused control.
  @internal
  ThemeColor get brand => _brand;

  /// [color] on this screen.
  @internal
  Color resolve(ThemeColor color) => color.resolve(_darkness);

  /// This screen for an app whose brand is [brand].
  @internal
  ThemeScreen withBrand(ThemeColor brand) => ThemeScreen(darkness: _darkness, platform: platform, brand: brand);
}
