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

import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_action_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_background_colors.dart';
import 'package:fiber_app/src/theme/tokens/color/colors/base_text_colors.dart';
import 'package:flutter/widgets.dart';

/// The colors of a theme, in families, each read by its role rather than
/// by its value: `Theme.colors.text.primary`, not "dark grey".
///
/// Fiber asks for the three families it reads itself, each with its
/// `primary` color: [action], the brand, [background], behind every page,
/// and [text], the color of every text. Every other family and every other
/// color is the app's own getter in `lib/gen/theme/colors.g.dart`,
/// which `fiber create` fills with a full set: the app renames, adds or
/// removes them as it likes. A family typed with the app's own class, such
/// as `ActionColors get action`, gives the colors the app adds to it as
/// typed as the others:
///
/// ```dart
/// final class Colors extends BaseColors {
///   const Colors();
///
///   @override
///   ActionColors get action => const ActionColors();
///
///   // background and text.
///
///   OutlineColors get outline => const OutlineColors();
///
///   Color get accent => const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)).color;
/// }
/// ```
///
/// A screen reads them through the `Theme` of the app, with no
/// `BuildContext`, in the mode on screen:
///
/// ```dart
/// Text.body1(S.cart.saved, color: Theme.colors.feedback.success);
/// Icon(Icons.star, color: Theme.colors.accent);
/// ```
abstract base class BaseColors {
  /// The colors of a theme.
  const BaseColors();

  /// The colors of what the user acts on: a button, a link.
  BaseActionColors get action;

  /// The colors behind the screens and their sections.
  BaseBackgroundColors get background;

  /// The colors of the texts.
  BaseTextColors get text;

  /// Whether the dark colors show.
  bool get isDark => ShownTheme.current.isDark;

  /// [isDark] as Flutter names it, for a widget of Flutter that asks for it:
  ///
  /// ```dart
  /// ThemeData(brightness: Theme.colors.brightness);
  /// ```
  Brightness get brightness => isDark ? Brightness.dark : Brightness.light;
}
