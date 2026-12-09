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
import 'package:fiber_app/src/app/theme/colors/theme_color.dart';
import 'package:fiber_app/src/app/theme/colors/theme_colors.dart';
import 'package:fiber_app/src/app/theme/fonts/font_family.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_fonts.dart';
import 'package:fiber_app/src/app/theme/interaction/theme_interaction.dart';
import 'package:fiber_app/src/app/theme/scales/theme_durations.dart';
import 'package:fiber_app/src/app/theme/scales/theme_radii.dart';
import 'package:fiber_app/src/app/theme/scales/theme_spacing.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The colors of the standard themes: a blue brand on a grey background.
const ThemeColors _standardColors = ThemeColors(
  action: ActionColors(
    primary: ThemeColor(light: Color(0xFF2563EB), dark: Color(0xFF60A5FA)),
  ),
  background: BackgroundColors(
    primary: ThemeColor(light: Color(0xFFF2F2F7), dark: Color(0xFF000000)),
  ),
  text: TextColors(
    primary: ThemeColor(light: Color(0xFF111827), dark: Color(0xFFF2F2F7)),
  ),
);

/// The look of an app: its colors in the light and the dark mode, its
/// fonts, how its controls answer the user, its spaces, the radii of its
/// corners and the pace of its animations.
///
/// A project is made for one family of devices, and its theme is the one of
/// that family: a [MobileTheme] for Android and iOS, a [DesktopTheme] for
/// macOS, Windows and Linux, or a [WebTheme] for the browsers. `fiber
/// create` asks for the family and writes the theme in
/// `lib/src/common/theme/`, filled with a palette and a scale of fonts to
/// change. `FiberApp` takes it and adapts it alone: it follows the light or
/// dark mode of the system, moves from one to the other with an animation,
/// and gives the fonts and the sizes of the system the app runs on.
///
/// ```dart
/// final class AppTheme extends MobileTheme {
///   const AppTheme() : super(colors: const AppColors(), fonts: const AppFonts());
/// }
///
/// FiberApp(router: router(), title: () => S.app.title, theme: const AppTheme());
/// ```
///
/// [colors] and [fonts] are required, and each of them only asks for what
/// no default could guess: the color of the brand, of the background and
/// of the texts, and the font family. The rest has defaults made for the
/// family.
///
/// A screen reads the theme with `context.theme`, in the mode and on the
/// system on screen, and is built again when the mode changes:
///
/// ```dart
/// Text(
///   S.home.title,
///   style: context.theme.fonts.title1.copyWith(color: context.theme.colors.action.primary),
/// );
/// ```
sealed class FiberTheme {
  /// The colors, in eight families such as `action` and `text`.
  final ThemeColors colors;

  /// The styles of text every family has, from `display` to `caption1`.
  /// The theme of the family, such as `context.mobileTheme`, gives the
  /// others.
  final ThemeFonts fonts;

  /// The spaces, such as the one around the content of a screen.
  final ThemeSpacing spacing;

  /// The radii of the corners.
  final ThemeRadii radii;

  /// The durations of the animations.
  final ThemeDurations durations;

  /// The family of devices this theme is made for.
  final FiberPlatformFamily family;

  final PlatformInteraction _interaction;
  final ThemeInteraction? _resolvedInteraction;
  final double _darkness;

  const FiberTheme._({
    required this.colors,
    required this.fonts,
    required this.spacing,
    required this.radii,
    required this.durations,
    required this.family,
    required this._interaction,
    this._resolvedInteraction,
    this._darkness = 0,
  });

  FiberTheme._on(
    FiberTheme theme, {
    required ThemeFonts fonts,
    required double darkness,
    required FiberPlatform platform,
  }) : this._(
         colors: theme.colors.resolve(darkness),
         fonts: fonts,
         spacing: theme.spacing,
         radii: theme.radii,
         durations: theme.durations,
         family: theme.family,
         interaction: theme._interaction,
         resolvedInteraction: theme._interaction.resolve(
           platform: platform,
           darkness: darkness,
           brand: theme.colors.action.brand,
         ),
         darkness: darkness,
       );

  /// The theme of an app of [family] that gives none: a blue brand on a
  /// grey background, in the font of the system.
  static FiberTheme standardOf(FiberPlatformFamily family) => switch (family) {
    FiberPlatformFamily.mobile => MobileTheme.standard,
    FiberPlatformFamily.desktop => DesktopTheme.standard,
    FiberPlatformFamily.web => WebTheme.standard,
  };

  /// How the controls answer the user: their smallest size and the colors
  /// laid over them when pressed, hovered or focused.
  ThemeInteraction get interaction =>
      _resolvedInteraction ??
      _interaction.resolve(platform: FiberPlatform.current, darkness: _darkness, brand: colors.action.brand);

  /// Whether the screen shows the dark colors, past the middle of the
  /// animation when the mode changes.
  bool get isDark => _darkness >= 0.5;

  /// [isDark] as Flutter names it, for a widget of Flutter that asks for it:
  ///
  /// ```dart
  /// ThemeData(brightness: context.theme.brightness);
  /// ```
  Brightness get brightness => isDark ? Brightness.dark : Brightness.light;

  /// This theme as shown on [platform] when the app is [darkness] of the
  /// way from the light mode, 0, to the dark mode, 1.
  @internal
  FiberTheme resolve({required double darkness, required FiberPlatform platform});
}

/// The theme of a mobile app, for Android phones and iOS phones and tablets.
///
/// Its fonts are [MobileFonts], written for Android and iOS, and its
/// controls follow a finger: [MobileInteraction] makes them 48 pixels on
/// Android and 44 on iOS. Only [colors] and [fonts] are required.
///
/// ```dart
/// final class AppTheme extends MobileTheme {
///   const AppTheme() : super(colors: const AppColors(), fonts: const AppFonts());
/// }
/// ```
base class MobileTheme extends FiberTheme {
  /// The theme of a mobile app that gives none.
  static const MobileTheme standard = MobileTheme(
    colors: _standardColors,
    fonts: MobileFonts(family: FontFamily.system),
  );

  /// The theme of a mobile app, from [colors] and [fonts].
  const MobileTheme({
    required super.colors,
    required MobileFonts super.fonts,
    MobileInteraction super.interaction = const MobileInteraction(),
    super.spacing = const ThemeSpacing(),
    super.radii = const ThemeRadii(),
    super.durations = const ThemeDurations(),
  }) : super._(family: FiberPlatformFamily.mobile);

  MobileTheme._on(MobileTheme theme, {required double darkness, required FiberPlatform platform})
    : super._on(theme, fonts: theme.fonts.resolve(platform), darkness: darkness, platform: platform);

  /// The styles of text of a mobile app, those every family has and its own.
  @override
  MobileFonts get fonts => super.fonts as MobileFonts;

  @internal
  @override
  MobileTheme resolve({required double darkness, required FiberPlatform platform}) =>
      MobileTheme._on(this, darkness: darkness, platform: platform);
}

/// The theme of a desktop app, for macOS, Windows and Linux.
///
/// Its fonts are [DesktopFonts], written for each of the three systems and
/// denser than on a phone. Its controls follow a mouse:
/// [DesktopInteraction] gives them a hovered color and makes them 28 pixels
/// on macOS and 32 elsewhere. Its animations are shorter, 100, 200 and 300
/// milliseconds, its corners tighter and its pages wider apart, unless
/// given. Only [colors] and [fonts] are required.
///
/// ```dart
/// final class AppTheme extends DesktopTheme {
///   const AppTheme() : super(colors: const AppColors(), fonts: const AppFonts());
/// }
/// ```
base class DesktopTheme extends FiberTheme {
  /// The theme of a desktop app that gives none.
  static const DesktopTheme standard = DesktopTheme(
    colors: _standardColors,
    fonts: DesktopFonts(family: FontFamily.system),
  );

  /// The theme of a desktop app, from [colors] and [fonts].
  const DesktopTheme({
    required super.colors,
    required DesktopFonts super.fonts,
    DesktopInteraction super.interaction = const DesktopInteraction(),
    super.spacing = const ThemeSpacing(page: 24),
    super.radii = const ThemeRadii(medium: 6, large: 10),
    super.durations = const ThemeDurations(
      fast: Duration(milliseconds: 100),
      normal: Duration(milliseconds: 200),
      slow: Duration(milliseconds: 300),
    ),
  }) : super._(family: FiberPlatformFamily.desktop);

  DesktopTheme._on(DesktopTheme theme, {required double darkness, required FiberPlatform platform})
    : super._on(theme, fonts: theme.fonts.resolve(platform), darkness: darkness, platform: platform);

  /// The styles of text of a desktop app, those every family has and its own.
  @override
  DesktopFonts get fonts => super.fonts as DesktopFonts;

  @internal
  @override
  DesktopTheme resolve({required double darkness, required FiberPlatform platform}) =>
      DesktopTheme._on(this, darkness: darkness, platform: platform);
}

/// The theme of a web app, for Chromium, Firefox and Safari.
///
/// Its fonts are [WebFonts], written once for every browser. Its controls
/// follow a mouse or a finger, since a page opens on a computer and on a
/// phone: [WebInteraction] gives them a hovered color and makes them 40
/// pixels. Its animations are shorter, 100, 200 and 300 milliseconds, and
/// its pages wider apart, unless given. Only [colors] and [fonts] are
/// required.
///
/// ```dart
/// final class AppTheme extends WebTheme {
///   const AppTheme() : super(colors: const AppColors(), fonts: const AppFonts());
/// }
/// ```
base class WebTheme extends FiberTheme {
  /// The theme of a web app that gives none.
  static const WebTheme standard = WebTheme(
    colors: _standardColors,
    fonts: WebFonts(family: FontFamily.system),
  );

  /// The theme of a web app, from [colors] and [fonts].
  const WebTheme({
    required super.colors,
    required WebFonts super.fonts,
    WebInteraction super.interaction = const WebInteraction(),
    super.spacing = const ThemeSpacing(page: 24),
    super.radii = const ThemeRadii(),
    super.durations = const ThemeDurations(
      fast: Duration(milliseconds: 100),
      normal: Duration(milliseconds: 200),
      slow: Duration(milliseconds: 300),
    ),
  }) : super._(family: FiberPlatformFamily.web);

  WebTheme._on(WebTheme theme, {required double darkness, required FiberPlatform platform})
    : super._on(theme, fonts: theme.fonts.resolve(platform), darkness: darkness, platform: platform);

  /// The styles of text of a web app, those every family has and its own.
  @override
  WebFonts get fonts => super.fonts as WebFonts;

  @internal
  @override
  WebTheme resolve({required double darkness, required FiberPlatform platform}) =>
      WebTheme._on(this, darkness: darkness, platform: platform);
}
