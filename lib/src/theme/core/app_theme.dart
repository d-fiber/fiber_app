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

import 'package:fiber_app/src/platform/platform_family.dart';
import 'package:fiber_app/src/theme/change/theme_change_animation.dart';
import 'package:fiber_app/src/theme/foundation/fonts/theme_font_family.dart';
import 'package:fiber_app/src/theme/foundation/springs/base_springs.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The theme the root of the app takes: the `BaseTheme` of the library of the family of the
/// app, such as the `Theme` of `lib/gen/theme/theme.g.dart`.
///
/// An app never extends it. It extends the `BaseTheme` of the library of
/// its family, `package:fiber_app/mobile.dart`,
/// `package:fiber_app/desktop.dart` or `package:fiber_app/web.dart`, which
/// `fiber create` imports, so that it only sees the fonts and the sizes of
/// its own devices, and the root of that family, `App`, `Desktop` or `Web`,
/// only takes a theme of it:
///
/// ```dart
/// App(router: router(), title: () => S.app.title, theme: const Theme());
/// ```
abstract base class AppTheme {
  /// A theme, for the `BaseTheme` of each family library.
  @internal
  const AppTheme();

  /// The family of devices the theme is made for, which tells the widgets
  /// whether the user points with a mouse.
  @internal
  PlatformFamily get family;

  /// How the app moves from one mode to the other, and in how long.
  @internal
  ThemeChangeAnimation get themeChangeAnimation;

  /// The style of every text that gives none: the body style, in the main
  /// text color.
  @internal
  TextStyle get textStyle;

  /// The family of every style of text that names none of its own.
  @internal
  ThemeFontFamily get fontFamily;

  /// The color the root of the app paints behind every page.
  @internal
  Color get pageColor;

  /// The color of the brand, from which the interaction fades the colors of
  /// a pressed, hovered or focused control.
  @internal
  Color get brand;

  /// The thickness of the scroll bars the root of the app draws.
  @internal
  double get scrollbarThickness;

  /// The color laid over a pressed widget of Material.
  @internal
  Color get pressedColor;

  /// The color laid over a widget of Material under the mouse.
  @internal
  Color get hoveredColor;

  /// The color laid over a widget of Material that has the focus.
  @internal
  Color get focusedColor;

  /// The springs the widgets move with when a style names one.
  @internal
  BaseSprings get motionSprings;
}
