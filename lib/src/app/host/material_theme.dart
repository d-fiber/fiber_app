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

import 'package:fiber_app/src/theme/core/app_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// The theme the widgets of Material read below the root of the app, made from
/// [theme] in the dark mode when [isDark], the light one otherwise.
///
/// Its colors come from the brand, its pages from the background of
/// [theme], the colors laid over a pressed, hovered or focused control
/// and the thickness of the scroll bars from its interaction, so that a
/// widget of Material looks like the rest of the app.
@internal
ThemeData materialThemeOf({required AppTheme theme, required bool isDark}) => ThemeData(
  colorSchemeSeed: theme.brand,
  brightness: isDark ? Brightness.dark : Brightness.light,
  scaffoldBackgroundColor: theme.pageColor,
  highlightColor: theme.pressedColor,
  splashColor: theme.pressedColor,
  hoverColor: theme.hoveredColor,
  focusColor: theme.focusedColor,
  scrollbarTheme: ScrollbarThemeData(thickness: WidgetStatePropertyAll<double>(theme.scrollbarThickness)),
);
