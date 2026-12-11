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
import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:fiber_app/src/app/theme/fonts/font_family.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// What `FiberApp` shows now: the light or the dark mode, the system it
/// adapts to and its theme.
///
/// The values of a theme are read without a `BuildContext`, such as
/// `Theme.colors.text.primary`, so they read the mode and the system
/// here. `FiberApp` writes them, and builds every widget again when they
/// change. Outside a `FiberApp`, the theme shows in the light mode, on the
/// system the app runs on.
@internal
final class ShownTheme {
  /// What `FiberApp` shows now.
  static final ShownTheme current = ShownTheme._();

  ShownTheme._();

  /// Whether the app shows the dark colors.
  bool isDark = false;

  /// The system `FiberApp` adapts to, or null outside a `FiberApp`.
  FiberPlatform? adaptedPlatform;

  /// The theme `FiberApp` shows, or null outside a `FiberApp`.
  FiberAppTheme? theme;

  /// The system the theme adapts to.
  FiberPlatform get platform => adaptedPlatform ?? FiberPlatform.current;

  /// The family of devices of the theme on screen, the family the app runs
  /// in outside a `FiberApp`.
  FiberPlatformFamily get family => theme?.family ?? FiberPlatformFamily.current;

  /// The color of the brand of the theme on screen, the red of the
  /// standard theme outside a `FiberApp`.
  Color get brand => theme?.brand ?? const Color(0xFFFA062B);

  /// The family of the fonts of the theme on screen, the font of the
  /// system outside a `FiberApp`.
  ThemeFontFamily get fontFamily => theme?.fontFamily ?? FontFamily.system;

  /// Forgets the app, when its `FiberApp` leaves the screen.
  void reset() {
    isDark = false;
    adaptedPlatform = null;
    theme = null;
  }
}
