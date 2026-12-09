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
import 'package:fiber_app/src/app/theme/fonts/font_family.dart';
import 'package:fiber_app/src/app/theme/fonts/platform_font.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font.dart';
import 'package:fiber_app/src/app/theme/fonts/theme_font_family.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The styles of text of a theme, as the screens read them.
///
/// An app writes the fonts of its family: [MobileFonts], [DesktopFonts] or
/// [WebFonts]. Each family has its own scale, made for its devices, and
/// they share the styles every screen needs, which this class holds:
/// [display], [largeTitle], [title1], [title2], [title3], [body1],
/// [body1Strong], [caption1] and [caption1Strong]. Each family adds its
/// own, such as `body2` on mobile or `subtitle1` on desktop and the web.
///
/// Each one only asks for the font family, [FontFamily.system], a font of
/// Google Fonts such as [FontFamily.inter], or a font the app ships in
/// `assets/fonts/`, such as `Assets.fonts.poppins`, and gives every style
/// a default.
///
/// A screen reads them with `context.theme.fonts`, as the [TextStyle] of
/// the system it runs on, and the styles of its family with
/// `context.mobileTheme.fonts`, `context.desktopTheme.fonts` or
/// `context.webTheme.fonts`. They hold no color: the text takes the one
/// `FiberApp` gives every text, the main text color of the theme, unless
/// the style is given another:
///
/// ```dart
/// Text('Tasks', style: context.theme.fonts.title1);
/// Text('3 left', style: context.theme.fonts.caption1.copyWith(color: context.theme.colors.text.secondary));
/// ```
sealed class ThemeFonts {
  /// The font of every style that names no family of its own.
  final ThemeFontFamily family;

  final PlatformFont _caption1;
  final PlatformFont _caption1Strong;
  final PlatformFont _body1;
  final PlatformFont _body1Strong;
  final PlatformFont _title3;
  final PlatformFont _title2;
  final PlatformFont _title1;
  final PlatformFont _largeTitle;
  final PlatformFont _display;
  final FiberPlatform? _platform;

  const ThemeFonts._({
    required this.family,
    required this._caption1,
    required this._caption1Strong,
    required this._body1,
    required this._body1Strong,
    required this._title3,
    required this._title2,
    required this._title1,
    required this._largeTitle,
    required this._display,
    this._platform,
  });

  /// The largest text of a screen, such as a total.
  TextStyle get display => _styleOf(_display);

  /// The title of a screen.
  TextStyle get largeTitle => _styleOf(_largeTitle);

  /// The title of a part of a screen, one step above [title2].
  TextStyle get title1 => _styleOf(_title1);

  /// The title of a section, one step above [title3].
  TextStyle get title2 => _styleOf(_title2);

  /// The title of a subsection or of a card.
  TextStyle get title3 => _styleOf(_title3);

  /// The text of most paragraphs, items and fields.
  TextStyle get body1 => _styleOf(_body1);

  /// [body1], heavier, such as the title of an item.
  TextStyle get body1Strong => _styleOf(_body1Strong);

  /// A short text beside or under another one, such as the label of a field.
  TextStyle get caption1 => _styleOf(_caption1);

  /// [caption1], heavier.
  TextStyle get caption1Strong => _styleOf(_caption1Strong);

  /// These styles as shown on [platform].
  @internal
  ThemeFonts resolve(FiberPlatform platform);

  TextStyle _styleOf(PlatformFont font) => font.on(_platform ?? FiberPlatform.current).style(family);
}

/// The styles of text of a mobile app, each written for Android and iOS
/// with a [MobileFont].
///
/// Only [family] is required. The defaults follow the scale of iOS, from
/// [caption2], 12 points, to [display], 60, with a body of 17, on both
/// systems: give a style a [MobileFont] with an `android` font of its own
/// to change it on Android only.
///
/// ```dart
/// final class AppFonts extends MobileFonts {
///   const AppFonts()
///     : super(
///         family: FontFamily.inter,
///         body1: const MobileFont(
///           android: ThemeFont(size: 16, height: 24 / 16),
///           ios: ThemeFont(size: 17, height: 22 / 17),
///         ),
///       );
/// }
/// ```
base class MobileFonts extends ThemeFonts {
  final MobileFont _body2;
  final MobileFont _body2Strong;
  final MobileFont _caption2;

  /// The styles of a mobile app, in [family]: every style has a default.
  const MobileFonts({
    required super.family,
    MobileFont super.display = const MobileFont.all(ThemeFont(size: 60, weight: FontWeight.w700, height: 70 / 60)),
    MobileFont super.largeTitle = const MobileFont.all(ThemeFont(size: 34, weight: FontWeight.w700, height: 41 / 34)),
    MobileFont super.title1 = const MobileFont.all(ThemeFont(size: 28, weight: FontWeight.w700, height: 34 / 28)),
    MobileFont super.title2 = const MobileFont.all(ThemeFont(size: 22, weight: FontWeight.w600, height: 28 / 22)),
    MobileFont super.title3 = const MobileFont.all(ThemeFont(size: 20, weight: FontWeight.w600, height: 25 / 20)),
    MobileFont super.body1 = const MobileFont.all(ThemeFont(size: 17, height: 22 / 17)),
    MobileFont super.body1Strong = const MobileFont.all(ThemeFont(size: 17, weight: FontWeight.w600, height: 22 / 17)),
    this._body2 = const MobileFont.all(ThemeFont(size: 15, height: 20 / 15)),
    this._body2Strong = const MobileFont.all(ThemeFont(size: 15, weight: FontWeight.w600, height: 20 / 15)),
    MobileFont super.caption1 = const MobileFont.all(ThemeFont(size: 13, height: 18 / 13)),
    MobileFont super.caption1Strong = const MobileFont.all(
      ThemeFont(size: 13, weight: FontWeight.w600, height: 18 / 13),
    ),
    this._caption2 = const MobileFont.all(ThemeFont(size: 12, height: 16 / 12)),
  }) : super._();

  MobileFonts._on(MobileFonts fonts, FiberPlatform platform)
    : _body2 = fonts._body2,
      _body2Strong = fonts._body2Strong,
      _caption2 = fonts._caption2,
      super._(
        family: fonts.family,
        caption1: fonts._caption1,
        caption1Strong: fonts._caption1Strong,
        body1: fonts._body1,
        body1Strong: fonts._body1Strong,
        title3: fonts._title3,
        title2: fonts._title2,
        title1: fonts._title1,
        largeTitle: fonts._largeTitle,
        display: fonts._display,
        platform: platform,
      );

  /// A secondary paragraph, one step below [body1], such as the detail of an item.
  TextStyle get body2 => _styleOf(_body2);

  /// [body2], semi-bold.
  TextStyle get body2Strong => _styleOf(_body2Strong);

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2 => _styleOf(_caption2);

  @internal
  @override
  MobileFonts resolve(FiberPlatform platform) => MobileFonts._on(this, platform);
}

/// The styles of text of a desktop app, each written for macOS, Windows
/// and Linux with a [DesktopFont].
///
/// Only [family] is required. The defaults follow the scale of macOS, denser
/// than on a phone, as a computer is read closer and with a mouse: from
/// [caption1], 10 points, to [display], 30, with a body of 13. Each title
/// has a regular and a strong weight.
///
/// ```dart
/// final class AppFonts extends DesktopFonts {
///   const AppFonts() : super(family: FontFamily.system);
/// }
/// ```
base class DesktopFonts extends ThemeFonts {
  final DesktopFont _title1Strong;
  final DesktopFont _title2Strong;
  final DesktopFont _title3Strong;
  final DesktopFont _subtitle1;
  final DesktopFont _subtitle2;

  /// The styles of a desktop app, in [family]: every style has a default.
  const DesktopFonts({
    required super.family,
    DesktopFont super.display = const DesktopFont.all(ThemeFont(size: 30, weight: FontWeight.w700, height: 40 / 30)),
    DesktopFont super.largeTitle = const DesktopFont.all(ThemeFont(size: 26, height: 32 / 26)),
    DesktopFont super.title1 = const DesktopFont.all(ThemeFont(size: 22, height: 26 / 22)),
    this._title1Strong = const DesktopFont.all(ThemeFont(size: 22, weight: FontWeight.w700, height: 26 / 22)),
    DesktopFont super.title2 = const DesktopFont.all(ThemeFont(size: 17, height: 22 / 17)),
    this._title2Strong = const DesktopFont.all(ThemeFont(size: 17, weight: FontWeight.w700, height: 22 / 17)),
    DesktopFont super.title3 = const DesktopFont.all(ThemeFont(size: 15, height: 20 / 15)),
    this._title3Strong = const DesktopFont.all(ThemeFont(size: 15, weight: FontWeight.w600, height: 20 / 15)),
    this._subtitle1 = const DesktopFont.all(ThemeFont(size: 13, weight: FontWeight.w700, height: 16 / 13)),
    this._subtitle2 = const DesktopFont.all(ThemeFont(size: 11, height: 14 / 11)),
    DesktopFont super.body1 = const DesktopFont.all(ThemeFont(size: 13, height: 16 / 13)),
    DesktopFont super.body1Strong = const DesktopFont.all(
      ThemeFont(size: 13, weight: FontWeight.w600, height: 16 / 13),
    ),
    DesktopFont super.caption1 = const DesktopFont.all(ThemeFont(size: 10, height: 13 / 10)),
    DesktopFont super.caption1Strong = const DesktopFont.all(
      ThemeFont(size: 10, weight: FontWeight.w600, height: 13 / 10),
    ),
  }) : super._();

  DesktopFonts._on(DesktopFonts fonts, FiberPlatform platform)
    : _title1Strong = fonts._title1Strong,
      _title2Strong = fonts._title2Strong,
      _title3Strong = fonts._title3Strong,
      _subtitle1 = fonts._subtitle1,
      _subtitle2 = fonts._subtitle2,
      super._(
        family: fonts.family,
        caption1: fonts._caption1,
        caption1Strong: fonts._caption1Strong,
        body1: fonts._body1,
        body1Strong: fonts._body1Strong,
        title3: fonts._title3,
        title2: fonts._title2,
        title1: fonts._title1,
        largeTitle: fonts._largeTitle,
        display: fonts._display,
        platform: platform,
      );

  /// [title1], bold.
  TextStyle get title1Strong => _styleOf(_title1Strong);

  /// [title2], bold.
  TextStyle get title2Strong => _styleOf(_title2Strong);

  /// [title3], semi-bold.
  TextStyle get title3Strong => _styleOf(_title3Strong);

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1 => _styleOf(_subtitle1);

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2 => _styleOf(_subtitle2);

  @internal
  @override
  DesktopFonts resolve(FiberPlatform platform) => DesktopFonts._on(this, platform);
}

/// The styles of text of a web app, each written once for every browser
/// with a [WebFont].
///
/// Only [family] is required. The defaults go from [caption2], 10 pixels,
/// to [display], 68, with a body of 14, and their regular texts have a
/// strong and a stronger weight.
///
/// ```dart
/// final class AppFonts extends WebFonts {
///   const AppFonts() : super(family: FontFamily.inter);
/// }
/// ```
base class WebFonts extends ThemeFonts {
  final WebFont _subtitle1;
  final WebFont _subtitle2;
  final WebFont _subtitle2Stronger;
  final WebFont _body1Stronger;
  final WebFont _caption1Stronger;
  final WebFont _caption2;
  final WebFont _caption2Strong;

  /// The styles of a web app, in [family]: every style has a default.
  const WebFonts({
    required super.family,
    WebFont super.display = const WebFont(ThemeFont(size: 68, weight: FontWeight.w600, height: 92 / 68)),
    WebFont super.largeTitle = const WebFont(ThemeFont(size: 40, weight: FontWeight.w600, height: 52 / 40)),
    WebFont super.title1 = const WebFont(ThemeFont(size: 32, weight: FontWeight.w600, height: 40 / 32)),
    WebFont super.title2 = const WebFont(ThemeFont(size: 28, weight: FontWeight.w600, height: 36 / 28)),
    WebFont super.title3 = const WebFont(ThemeFont(size: 24, weight: FontWeight.w600, height: 32 / 24)),
    this._subtitle1 = const WebFont(ThemeFont(size: 20, weight: FontWeight.w600, height: 26 / 20)),
    this._subtitle2 = const WebFont(ThemeFont(size: 16, weight: FontWeight.w600, height: 22 / 16)),
    this._subtitle2Stronger = const WebFont(ThemeFont(size: 16, weight: FontWeight.w700, height: 22 / 16)),
    WebFont super.body1 = const WebFont(ThemeFont(size: 14, height: 20 / 14)),
    WebFont super.body1Strong = const WebFont(ThemeFont(size: 14, weight: FontWeight.w600, height: 20 / 14)),
    this._body1Stronger = const WebFont(ThemeFont(size: 14, weight: FontWeight.w700, height: 20 / 14)),
    WebFont super.caption1 = const WebFont(ThemeFont(size: 12, height: 16 / 12)),
    WebFont super.caption1Strong = const WebFont(ThemeFont(size: 12, weight: FontWeight.w600, height: 16 / 12)),
    this._caption1Stronger = const WebFont(ThemeFont(size: 12, weight: FontWeight.w700, height: 16 / 12)),
    this._caption2 = const WebFont(ThemeFont(size: 10, height: 14 / 10)),
    this._caption2Strong = const WebFont(ThemeFont(size: 10, weight: FontWeight.w600, height: 14 / 10)),
  }) : super._();

  WebFonts._on(WebFonts fonts, FiberPlatform platform)
    : _subtitle1 = fonts._subtitle1,
      _subtitle2 = fonts._subtitle2,
      _subtitle2Stronger = fonts._subtitle2Stronger,
      _body1Stronger = fonts._body1Stronger,
      _caption1Stronger = fonts._caption1Stronger,
      _caption2 = fonts._caption2,
      _caption2Strong = fonts._caption2Strong,
      super._(
        family: fonts.family,
        caption1: fonts._caption1,
        caption1Strong: fonts._caption1Strong,
        body1: fonts._body1,
        body1Strong: fonts._body1Strong,
        title3: fonts._title3,
        title2: fonts._title2,
        title1: fonts._title1,
        largeTitle: fonts._largeTitle,
        display: fonts._display,
        platform: platform,
      );

  /// The title of a group, one step above [subtitle2].
  TextStyle get subtitle1 => _styleOf(_subtitle1);

  /// The title of a small group, such as a list or a form.
  TextStyle get subtitle2 => _styleOf(_subtitle2);

  /// [subtitle2], bold.
  TextStyle get subtitle2Stronger => _styleOf(_subtitle2Stronger);

  /// [body1], bold.
  TextStyle get body1Stronger => _styleOf(_body1Stronger);

  /// [caption1], bold.
  TextStyle get caption1Stronger => _styleOf(_caption1Stronger);

  /// The smallest text, such as a date, a badge or a legal mention.
  TextStyle get caption2 => _styleOf(_caption2);

  /// [caption2], semi-bold.
  TextStyle get caption2Strong => _styleOf(_caption2Strong);

  @internal
  @override
  WebFonts resolve(FiberPlatform platform) => WebFonts._on(this, platform);
}
