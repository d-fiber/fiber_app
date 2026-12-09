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
import 'package:fiber_app/src/app/platform/fiber_platform_scope.dart';
import 'package:fiber_app/src/app/theme/colors/standard_colors.dart';
import 'package:fiber_app/src/app/theme/colors/theme_colors.dart';
import 'package:fiber_app/src/app/theme/desktop/theme_fonts.dart';
import 'package:fiber_app/src/app/theme/desktop/theme_interaction.dart';
import 'package:fiber_app/src/app/theme/family_theme.dart';
import 'package:fiber_app/src/app/theme/fonts/font_family.dart';
import 'package:fiber_app/src/app/theme/scales/theme_durations.dart';
import 'package:fiber_app/src/app/theme/scales/theme_radii.dart';
import 'package:fiber_app/src/app/theme/scales/theme_spacing.dart';
import 'package:fiber_app/src/app/theme/theme_screen.dart';
import 'package:fiber_app/src/app/theme/widgets/fiber_theme_scope.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The look of the app, for macOS, Windows and Linux computers: its
/// colors in the light and the dark mode, its fonts, how its controls
/// answer a mouse and a keyboard, its spaces, the radii of its corners and
/// the pace of its animations.
///
/// `fiber create` writes it in `lib/src/common/theme/`, one file for each
/// part, each the app's own class, so that the app adds the values it
/// needs. `FiberApp` takes it and adapts it alone: it follows the light or
/// dark mode of the system, moves from one to the other with an animation,
/// and gives the fonts and the sizes of the system the app runs on.
///
/// The colors and the interaction change with the mode, so the theme takes
/// their constructors, `AppColors.new`, and builds them for the screen it
/// shows. `theme.dart` also declares `context.theme`, typed with the
/// classes of the app:
///
/// ```dart
/// final class AppTheme extends FiberTheme<AppColors, AppInteraction, AppSpacing, AppRadii, AppDurations> {
///   const AppTheme()
///     : super(
///         colors: AppColors.new,
///         fonts: const AppFonts(),
///         interaction: AppInteraction.new,
///         spacing: const AppSpacing(),
///         radii: const AppRadii(),
///         durations: const AppDurations(),
///       );
/// }
///
/// extension AppThemeContextExtension on BuildContext {
///   FiberTheme<AppColors, AppInteraction, AppSpacing, AppRadii, AppDurations> get theme => FiberTheme.of(this);
/// }
///
/// FiberApp(router: router(), title: () => S.app.title, theme: const AppTheme());
/// ```
///
/// A screen reads it with `context.theme`, in the mode and on the system on
/// screen, and is built again when the mode changes:
///
/// ```dart
/// Text(S.home.title, style: context.theme.fonts.title1.copyWith(color: context.theme.colors.brand));
/// ```
base class FiberTheme<
  C extends ThemeColors,
  I extends ThemeInteraction,
  S extends ThemeSpacing,
  R extends ThemeRadii,
  D extends ThemeDurations
>
    extends FamilyTheme<ThemeFonts, C, I, S, R, D> {
  /// The theme of an app that gives none: a red brand on a light grey
  /// background, in the font of the system, every other value at its
  /// default.
  static const FiberTheme<ThemeColors, ThemeInteraction, ThemeSpacing, ThemeRadii, ThemeDurations> standard =
      FiberTheme(
        colors: standardColors,
        fonts: ThemeFonts(family: FontFamily.system),
        interaction: ThemeInteraction.new,
        spacing: ThemeSpacing(),
        radii: ThemeRadii(),
        durations: ThemeDurations(),
      );

  /// The theme of the app, from the constructors of its [colors] and its
  /// [interaction], and its other parts.
  const FiberTheme({
    required super.colors,
    required super.fonts,
    required super.interaction,
    required super.spacing,
    required super.radii,
    required super.durations,
  });

  FiberTheme._on(FiberTheme<C, I, S, R, D> super.theme, {required super.screen, required super.fonts}) : super.on();

  /// The theme `FiberApp` shows above [context], in the mode and on the
  /// system on screen, typed with the classes of the app.
  ///
  /// `theme.dart` reads it once, in the getter `context.theme`, and the
  /// types come from that getter:
  ///
  /// ```dart
  /// FiberTheme<AppColors, AppInteraction, AppSpacing, AppRadii, AppDurations> get theme => FiberTheme.of(this);
  /// ```
  ///
  /// Outside a `FiberApp`, it is the [standard] theme in the light mode. It
  /// throws when the theme on screen is not made of these classes, such as
  /// a `FiberApp` given no theme while the app reads its own colors.
  static FiberTheme<C, I, S, R, D> of<
    C extends ThemeColors,
    I extends ThemeInteraction,
    S extends ThemeSpacing,
    R extends ThemeRadii,
    D extends ThemeDurations
  >(BuildContext context) {
    final theme =
        FiberThemeScope.maybeOf(context) ?? standard.resolve(darkness: 0, platform: FiberPlatformScope.of(context));
    if (theme is FiberTheme<C, I, S, R, D>) return theme;
    throw FlutterError(
      'The theme on screen is not a FiberTheme<$C, $I, $S, $R, $D>: give FiberApp the theme of the app, '
      'such as theme: const AppTheme(), and read it with the theme library of its family.',
    );
  }

  @internal
  @override
  FiberTheme<C, I, S, R, D> resolve({required double darkness, required FiberPlatform platform}) => FiberTheme._on(
    this,
    screen: ThemeScreen(darkness: darkness, platform: platform),
    fonts: fonts.resolve(platform),
  );
}
