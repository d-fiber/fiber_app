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

import 'package:fiber_app/src/app/theme/colors/fiber_action_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_background_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_feedback_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_navigation_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_outline_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_shadow_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_surface_colors.dart';
import 'package:fiber_app/src/app/theme/colors/fiber_text_colors.dart';
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:flutter/widgets.dart';

/// The colors of a theme, in eight families, each read by its role rather
/// than by its value: `Theme.colors.text.primary`, not "dark grey".
///
/// Every family, and every color of a family, is an abstract getter: the
/// app writes all of them, so that every base color of the app sits in
/// one file, `lib/src/common/theme/colors.dart`, which `fiber create`
/// fills with a value for each. The app changes a value there, and adds a
/// color of its own as a new getter, to the theme or to a family. A family
/// typed with the app's own class, such as `ActionColors get action`,
/// gives the colors the app adds to it as typed as the others:
///
/// ```dart
/// final class Colors extends FiberColors {
///   const Colors();
///
///   @override
///   ActionColors get action => const ActionColors();
///
///   // background, text, feedback, outline, shadow, surface, navigation.
///
///   Color get accent => const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)).color;
/// }
/// ```
///
/// A screen reads them through the `Theme` of the app, with no
/// `BuildContext`, in the mode on screen:
///
/// ```dart
/// Text('Saved', style: TextStyle(color: Theme.colors.feedback.success));
/// Icon(Icons.star, color: Theme.colors.accent);
/// ```
abstract base class FiberColors {
  /// The colors of a theme.
  const FiberColors();

  /// The colors of what the user acts on: a button, a link.
  FiberActionColors get action;

  /// The colors behind the screens and their sections.
  FiberBackgroundColors get background;

  /// The colors of the texts.
  FiberTextColors get text;

  /// The colors of the states: an error, a success, a warning, a piece of
  /// information.
  FiberFeedbackColors get feedback;

  /// The colors of the borders and the lines between two items.
  FiberOutlineColors get outline;

  /// The colors of the shadows.
  FiberShadowColors get shadow;

  /// The colors of the cards and of the filled controls.
  FiberSurfaceColors get surface;

  /// The colors of the top bar and of the bottom bar.
  FiberNavigationColors get navigation;

  /// Whether the dark colors show.
  bool get isDark => ShownTheme.current.isDark;

  /// [isDark] as Flutter names it, for a widget of Flutter that asks for it:
  ///
  /// ```dart
  /// ThemeData(brightness: Theme.colors.brightness);
  /// ```
  Brightness get brightness => isDark ? Brightness.dark : Brightness.light;
}
