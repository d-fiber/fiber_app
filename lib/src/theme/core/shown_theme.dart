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

import 'package:fiber_app/src/platform/device_platform.dart';
import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/core/app_theme.dart';
import 'package:fiber_app/src/theme/foundation/fonts/font_family.dart';
import 'package:fiber_app/src/theme/foundation/fonts/theme_font_family.dart';
import 'package:fiber_app/src/theme/foundation/springs/base_springs.dart';
import 'package:fiber_app/src/theme/foundation/springs/standard_springs.dart';
import 'package:fiber_app/src/theme/foundation/variants/contrast.dart';
import 'package:fiber_app/src/theme/foundation/variants/interface_level.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// What the root of the app shows now: the light or the dark mode, the contrast, the
/// level of the surface being built, the system it adapts to and its theme.
///
/// The values of a theme are read without a `BuildContext`, such as
/// `Theme.colors.text.primary`, so they read the mode and the system
/// here. The root of the app writes them, and builds every widget again when they
/// change. Outside the root of the app, the theme shows in the light mode, on the
/// system the app runs on.
@internal
final class ShownTheme {
  /// What the root of the app shows now.
  static final ShownTheme current = ShownTheme._();
  bool _isDark = false;
  bool? _isScopedDark;
  InterfaceLevel? _scopedInterfaceLevel;

  /// The contrast the user asks the system for.
  Contrast contrast = Contrast.standard;

  /// The system the root of the app adapts to, or null outside the root of the app.
  DevicePlatform? adaptedPlatform;

  /// The theme the root of the app shows, or null outside the root of the app.
  AppTheme? theme;

  ShownTheme._();

  /// Whether the app shows the dark colors, those of the nearest
  /// `BrightnessScope` while its subtree is built.
  bool get isDark => _isScopedDark ?? _isDark;

  /// Shows the dark colors of the system when [isDark], the light ones
  /// otherwise.
  set isDark(bool isDark) => _isDark = isDark;

  /// The level of the surface being built: [InterfaceLevel.base] for a
  /// screen, [InterfaceLevel.elevated] inside what opens over it.
  InterfaceLevel get interfaceLevel => _scopedInterfaceLevel ?? InterfaceLevel.base;

  /// The system the theme adapts to.
  DevicePlatform get platform => adaptedPlatform ?? DevicePlatform.current;

  /// The family of devices of the theme on screen, the family the app runs
  /// in outside the root of the app.
  PlatformFamily get family => theme?.family ?? PlatformFamily.current;

  /// The color of the brand of the theme on screen, the red of the
  /// standard theme outside the root of the app.
  Color get brand => theme?.brand ?? const Color(0xFFFA062B);

  /// The family of the fonts of the theme on screen, the font of the
  /// system outside the root of the app.
  ThemeFontFamily get fontFamily => theme?.fontFamily ?? FontFamily.system;

  /// The springs of the theme on screen, those `fiber create` writes
  /// outside the root of the app or for a theme that gives none.
  BaseSprings get springs => theme?.motionSprings ?? const StandardSprings();

  /// Runs [build] with the dark colors when [isDark] is true, the light ones
  /// when it is false, and on a surface at [interfaceLevel] when given, then
  /// shows again what was shown before.
  ///
  /// A scope calls it around the build of its subtree, so that the colors
  /// read there follow the scope.
  T runScoped<T>({required T Function() build, bool? isDark, InterfaceLevel? interfaceLevel}) {
    final isOuterDark = _isScopedDark;
    final level = _scopedInterfaceLevel;
    _isScopedDark = isDark ?? isOuterDark;
    _scopedInterfaceLevel = interfaceLevel ?? level;
    try {
      return build();
    } finally {
      _isScopedDark = isOuterDark;
      _scopedInterfaceLevel = level;
    }
  }

  /// Forgets the app, when its root leaves the screen.
  void reset() {
    _isDark = false;
    _isScopedDark = null;
    _scopedInterfaceLevel = null;
    contrast = Contrast.standard;
    adaptedPlatform = null;
    theme = null;
  }
}
