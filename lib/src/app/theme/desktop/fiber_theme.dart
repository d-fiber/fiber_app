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

import 'package:fiber_app/src/app/theme/colors/standard_colors.dart';
import 'package:fiber_app/src/app/theme/desktop/theme_fonts.dart';
import 'package:fiber_app/src/app/theme/family_theme.dart';
import 'package:fiber_app/src/app/theme/fonts/font_family.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:fiber_app/src/app/theme/scales/theme_durations.dart';

/// The look of the app, for macOS, Windows and Linux computers: its
/// colors in the light and the dark mode, its fonts, how its controls
/// answer a mouse and a keyboard, its spaces, the radii of its corners and
/// the pace of its animations.
///
/// `fiber create` writes it in `lib/src/common/theme/`, one file for each
/// part, each the app's own class, so that the app overrides the values it
/// changes and adds those it needs. `theme.dart` declares `AppTheme`, which
/// holds every part as a constant, so that any code reads the theme with
/// no `BuildContext`, typed with the classes of the app. It gives
/// `FiberApp` the parts `FiberApp` reads: the colors, the fonts and the
/// durations.
///
/// ```dart
/// final class AppTheme extends FiberTheme {
///   static const AppColors colors = AppColors();
///   static const AppFonts fonts = AppFonts();
///   static const AppInteraction interaction = AppInteraction();
///   static const AppSpacing spacing = AppSpacing();
///   static const AppRadii radii = AppRadii();
///   static const AppDurations durations = AppDurations();
///
///   const AppTheme() : super(colors: colors, fonts: fonts, durations: durations);
/// }
///
/// FiberApp(router: router(), title: () => S.app.title, theme: const AppTheme());
/// ```
///
/// `FiberApp` adapts it alone: it follows the light or dark mode of the
/// system, moves from one to the other with an animation, and gives the
/// fonts and the sizes of the system the app runs on. A screen reads it in
/// its `build`, and `FiberApp` builds every widget again, keeping their
/// state, when the mode changes:
///
/// ```dart
/// Text(S.home.title, style: AppTheme.fonts.title1.copyWith(color: AppTheme.colors.accent));
/// ```
base class FiberTheme extends FamilyTheme<ThemeFonts> {
  /// The theme of an app that gives none: a red brand on a light grey
  /// background, in the font of the system, every other value at its
  /// default.
  static const FiberTheme standard = FiberTheme(colors: StandardColors(), fonts: _StandardFonts());

  /// The theme of the app, from the parts `FiberApp` reads: its [colors],
  /// its [fonts] and its [durations], the default ones unless given.
  const FiberTheme({required super.colors, required super.fonts, super.durations = const ThemeDurations()});
}

final class _StandardFonts extends ThemeFonts {
  const _StandardFonts();

  @override
  ThemeFontFamily get family => FontFamily.system;
}
