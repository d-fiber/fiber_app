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
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The theme `FiberApp` takes: the `FiberTheme` of the theme library of the
/// app, such as the `AppTheme` of `lib/src/common/theme/theme.dart`.
///
/// An app never extends it. It extends the `FiberTheme` of the library of
/// its family, `package:fiber_app/theme/mobile.dart`,
/// `package:fiber_app/theme/desktop.dart` or
/// `package:fiber_app/theme/web.dart`, which `fiber create` imports, so
/// that it only sees the fonts and the sizes of its own devices:
///
/// ```dart
/// FiberApp(router: router(), title: () => S.app.title, theme: const AppTheme());
/// ```
abstract base class FiberAppTheme {
  /// A theme, for the `FiberTheme` of each theme library.
  @internal
  const FiberAppTheme();

  /// Whether the screen shows the dark colors, past the middle of the
  /// animation when the mode changes.
  bool get isDark;

  /// [isDark] as Flutter names it, for a widget of Flutter that asks for it:
  ///
  /// ```dart
  /// ThemeData(brightness: context.theme.brightness);
  /// ```
  Brightness get brightness => isDark ? Brightness.dark : Brightness.light;

  /// The time the colors take to move from one mode to the other.
  @internal
  Duration get themeChange;

  /// The style of every text that gives none: the body style, in the main
  /// text color.
  @internal
  TextStyle get textStyle;

  /// The color `FiberApp` paints behind every page.
  @internal
  Color get pageColor;

  /// This theme as shown on [platform] when the app is [darkness] of the
  /// way from the light mode, 0, to the dark mode, 1.
  @internal
  FiberAppTheme resolve({required double darkness, required FiberPlatform platform});
}
