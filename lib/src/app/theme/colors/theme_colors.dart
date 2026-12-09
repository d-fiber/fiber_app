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

import 'package:fiber_app/src/app/theme/colors/theme_color.dart';
import 'package:fiber_app/src/app/theme/theme_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The colors of a theme, in eight families, each read by its role rather
/// than by its value: `context.theme.colors.text.primary`, not "dark grey".
///
/// Three colors are required, since no default could match a brand: the
/// `primary` of [action], of [background] and of [text]. Every other color
/// has a default, in the light and the dark mode, and is given only to
/// change it.
///
/// An app writes its colors in `lib/src/common/theme/colors.dart`. Its
/// constructor takes the [ThemeScreen] the theme shows and hands it on,
/// and the theme names it, `colors: AppColors.new`, to build the colors of
/// each mode. A color of the app's own is a getter that gives a
/// [ThemeColor] to [resolve], and is read like the others, in the mode on
/// screen:
///
/// ```dart
/// final class AppColors extends ThemeColors {
///   const AppColors(super.screen)
///     : super(
///         action: const ActionColors(primary: ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8))),
///         background: const BackgroundColors(primary: ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120))),
///         text: const TextColors(primary: ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9))),
///       );
///
///   Color get brand => resolve(const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)));
/// }
///
/// Text('Saved', style: TextStyle(color: context.theme.colors.feedback.success));
/// Icon(Icons.star, color: context.theme.colors.brand);
/// ```
base class ThemeColors {
  final ThemeScreen _screen;
  final ActionColors _action;
  final BackgroundColors _background;
  final TextColors _text;
  final FeedbackColors _feedback;
  final OutlineColors _outline;
  final ShadowColors _shadow;
  final SurfaceColors _surface;
  final NavigationColors _navigation;

  /// The colors of a theme on the screen it shows: [action], [background]
  /// and [text] are required, the others have defaults.
  const ThemeColors(
    this._screen, {
    required this._action,
    required this._background,
    required this._text,
    this._feedback = const FeedbackColors(),
    this._outline = const OutlineColors(),
    this._shadow = const ShadowColors(),
    this._surface = const SurfaceColors(),
    this._navigation = const NavigationColors(),
  });

  /// The colors of what the user acts on: a button, a link.
  ActionColors get action => _action._at(_screen.darkness);

  /// The colors behind the screens and their sections.
  BackgroundColors get background => _background._at(_screen.darkness);

  /// The colors of the texts.
  TextColors get text => _text._at(_screen.darkness);

  /// The colors of the states: an error, a success, a warning, a piece of
  /// information.
  FeedbackColors get feedback => _feedback._at(_screen.darkness);

  /// The colors of the borders and the lines between two items.
  OutlineColors get outline => _outline._at(_screen.darkness);

  /// The colors of the shadows.
  ShadowColors get shadow => _shadow._at(_screen.darkness);

  /// The colors of the cards and of the filled controls.
  SurfaceColors get surface => _surface._at(_screen.darkness);

  /// The colors of the top bar and of the bottom bar.
  NavigationColors get navigation => _navigation._at(_screen.darkness);

  /// The color of the brand, in both modes, from which the theme fades the
  /// colors of a pressed, hovered or focused control.
  @internal
  ThemeColor get brand => _action._primary;

  /// [color] in the mode on screen, for a color the app adds:
  ///
  /// ```dart
  /// Color get brand => resolve(const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)));
  /// ```
  @protected
  Color resolve(ThemeColor color) => _screen.resolve(color);
}

/// The colors of what the user acts on: a filled button, a link, a selected
/// item.
///
/// [primary] is required: it is the color of the brand. The others have
/// defaults: [onPrimary] is white and [link] a blue, `0xFF1680D1`, in both
/// modes.
///
/// ```dart
/// const ActionColors(
///   primary: ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8)),
///   link: ThemeColor(light: Color(0xFF2563EB), dark: Color(0xFF60A5FA)),
/// );
/// ```
final class ActionColors {
  final ThemeColor _primary;
  final ThemeColor _onPrimary;
  final ThemeColor _link;
  final double _darkness;

  /// The colors of the actions, from the color of the brand.
  const ActionColors({
    required this._primary,
    this._onPrimary = const ThemeColor.both(Color(0xFFFFFFFF)),
    this._link = const ThemeColor.both(Color(0xFF1680D1)),
  }) : _darkness = 0;

  const ActionColors._({
    required this._primary,
    required this._onPrimary,
    required this._link,
    required this._darkness,
  });

  /// The color of the main action of a screen, such as the background of a
  /// filled button.
  Color get primary => _primary.resolve(_darkness);

  /// The color of what sits on [primary], such as the label of a filled
  /// button.
  Color get onPrimary => _onPrimary.resolve(_darkness);

  /// The color of a text the user taps, such as a link.
  Color get link => _link.resolve(_darkness);

  /// [primary] at an alpha of 125 out of 255, behind a pressed or a
  /// selected item. It always follows [primary].
  Color get highlight => primary.withAlpha(125);

  ActionColors _at(double darkness) =>
      ActionColors._(primary: _primary, onPrimary: _onPrimary, link: _link, darkness: darkness);
}

/// The colors behind the screens and their sections.
///
/// [primary] is required. [secondary], the color of a section raised above
/// it, is `0xFFFCFAFC` in the light mode and `0xFF252525` in the dark mode
/// unless given.
///
/// ```dart
/// const BackgroundColors(
///   primary: ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120)),
/// );
/// ```
final class BackgroundColors {
  final ThemeColor _primary;
  final ThemeColor _secondary;
  final double _darkness;

  /// The colors of the backgrounds, from the one behind every screen.
  const BackgroundColors({
    required this._primary,
    this._secondary = const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)),
  }) : _darkness = 0;

  const BackgroundColors._({required this._primary, required this._secondary, required this._darkness});

  /// The color behind a whole screen, which `FiberApp` paints behind every
  /// page.
  Color get primary => _primary.resolve(_darkness);

  /// The color behind a section raised above [primary], such as a sheet.
  Color get secondary => _secondary.resolve(_darkness);

  BackgroundColors _at(double darkness) =>
      BackgroundColors._(primary: _primary, secondary: _secondary, darkness: darkness);
}

/// The colors of the texts.
///
/// [primary] is required: `FiberApp` writes every text in it unless told
/// otherwise. The others are greys made for both modes unless given:
/// [secondary] `0xFF797979` and `0xB3F1F2F4`, [tertiary] `0xFFCDCCCE` and
/// `0xFF5A5960`, [placeholder] `0xFF8B8B90` and `0xFF7D7D80`.
///
/// ```dart
/// const TextColors(
///   primary: ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9)),
/// );
/// ```
final class TextColors {
  final ThemeColor _primary;
  final ThemeColor _secondary;
  final ThemeColor _tertiary;
  final ThemeColor _placeholder;
  final double _darkness;

  /// The colors of the texts, from the main one.
  const TextColors({
    required this._primary,
    this._secondary = const ThemeColor(light: Color(0xFF797979), dark: Color(0xB3F1F2F4)),
    this._tertiary = const ThemeColor(light: Color(0xFFCDCCCE), dark: Color(0xFF5A5960)),
    this._placeholder = const ThemeColor(light: Color(0xFF8B8B90), dark: Color(0xFF7D7D80)),
  }) : _darkness = 0;

  const TextColors._({
    required this._primary,
    required this._secondary,
    required this._tertiary,
    required this._placeholder,
    required this._darkness,
  });

  /// The color of the main texts, a title or a paragraph.
  Color get primary => _primary.resolve(_darkness);

  /// The color of a text that goes with a main one, such as a subtitle.
  Color get secondary => _secondary.resolve(_darkness);

  /// The color of the least important texts, such as a disabled label.
  Color get tertiary => _tertiary.resolve(_darkness);

  /// The color of the hint of an empty field.
  Color get placeholder => _placeholder.resolve(_darkness);

  TextColors _at(double darkness) => TextColors._(
    primary: _primary,
    secondary: _secondary,
    tertiary: _tertiary,
    placeholder: _placeholder,
    darkness: darkness,
  );
}

/// The colors of the states a screen reports: red for an error, green for a
/// success, orange for a warning and blue for a piece of information,
/// unless given.
///
/// ```dart
/// const FeedbackColors(error: ThemeColor(light: Color(0xFFDC2626), dark: Color(0xFFF87171)));
/// ```
final class FeedbackColors {
  final ThemeColor _error;
  final ThemeColor _success;
  final ThemeColor _warning;
  final ThemeColor _info;
  final double _darkness;

  /// The colors of the states, each with its default.
  const FeedbackColors({
    this._error = const ThemeColor.both(Color(0xFFE34F45)),
    this._success = const ThemeColor.both(Color(0xFF34C175)),
    this._warning = const ThemeColor.both(Color(0xFFFD7F2B)),
    this._info = const ThemeColor(light: Color(0xFF007AFF), dark: Color(0xFF5AC8FA)),
  }) : _darkness = 0;

  const FeedbackColors._({
    required this._error,
    required this._success,
    required this._warning,
    required this._info,
    required this._darkness,
  });

  /// The color of a failure, such as the message of a field the user got
  /// wrong.
  Color get error => _error.resolve(_darkness);

  /// The color of a success, such as a banner that confirms a payment.
  Color get success => _success.resolve(_darkness);

  /// The color of what needs attention without being a failure.
  Color get warning => _warning.resolve(_darkness);

  /// The color of a neutral piece of information.
  Color get info => _info.resolve(_darkness);

  FeedbackColors _at(double darkness) =>
      FeedbackColors._(error: _error, success: _success, warning: _warning, info: _info, darkness: darkness);
}

/// The colors of the borders and of the lines between two items, light
/// greys unless given.
///
/// ```dart
/// const OutlineColors(border: ThemeColor(light: Color(0xFFE2E8F0), dark: Color(0xFF334155)));
/// ```
final class OutlineColors {
  final ThemeColor _border;
  final ThemeColor _separator;
  final double _darkness;

  /// The colors of the outlines, each with its default.
  const OutlineColors({
    this._border = const ThemeColor(light: Color(0xFFDCDEDE), dark: Color(0xFF333333)),
    this._separator = const ThemeColor(light: Color(0x6696969C), dark: Color(0xFF2B303B)),
  }) : _darkness = 0;

  const OutlineColors._({required this._border, required this._separator, required this._darkness});

  /// The color of the border of an element, such as a text field.
  Color get border => _border.resolve(_darkness);

  /// The color of the thin line between two items of a list.
  Color get separator => _separator.resolve(_darkness);

  OutlineColors _at(double darkness) => OutlineColors._(border: _border, separator: _separator, darkness: darkness);
}

/// The colors of the shadows, translucent blacks unless given.
///
/// ```dart
/// const ShadowColors(primary: ThemeColor.both(Color(0x40000000)));
/// ```
final class ShadowColors {
  final ThemeColor _primary;
  final ThemeColor _secondary;
  final double _darkness;

  /// The colors of the shadows, each with its default.
  const ShadowColors({
    this._primary = const ThemeColor.both(Color(0x32000000)),
    this._secondary = const ThemeColor(light: Color(0x1A000000), dark: Color(0x00000000)),
  }) : _darkness = 0;

  const ShadowColors._({required this._primary, required this._secondary, required this._darkness});

  /// The color of a marked shadow, under an element that floats.
  Color get primary => _primary.resolve(_darkness);

  /// The color of a light shadow, under a card that rests on its
  /// background. It is transparent in the dark mode unless given, where a
  /// shadow hardly shows.
  Color get secondary => _secondary.resolve(_darkness);

  ShadowColors _at(double darkness) => ShadowColors._(primary: _primary, secondary: _secondary, darkness: darkness);
}

/// The colors of the cards and of the filled controls, unless given.
///
/// ```dart
/// const SurfaceColors(section: ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1E293B)));
/// ```
final class SurfaceColors {
  final ThemeColor _section;
  final ThemeColor _fill;
  final ThemeColor _inactive;
  final double _darkness;

  /// The colors of the surfaces, each with its default.
  const SurfaceColors({
    this._section = const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1C1C1E)),
    this._fill = const ThemeColor(light: Color(0x1E767680), dark: Color(0x3D767680)),
    this._inactive = const ThemeColor.both(Color(0xFFBBBCC1)),
  }) : _darkness = 0;

  const SurfaceColors._({
    required this._section,
    required this._fill,
    required this._inactive,
    required this._darkness,
  });

  /// The color of a card or of a section of a list.
  Color get section => _section.resolve(_darkness);

  /// The color of a filled control, such as the selected segment of a
  /// segmented control.
  Color get fill => _fill.resolve(_darkness);

  /// The color of a disabled control.
  Color get inactive => _inactive.resolve(_darkness);

  SurfaceColors _at(double darkness) =>
      SurfaceColors._(section: _section, fill: _fill, inactive: _inactive, darkness: darkness);
}

/// The colors of the top bar and of the bottom bar, `0xFFFCFAFC` in the
/// light mode and `0xFF252525` in the dark mode unless given.
///
/// ```dart
/// const NavigationColors(
///   topBar: ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF111827)),
/// );
/// ```
final class NavigationColors {
  final ThemeColor _topBar;
  final ThemeColor _bottomBar;
  final double _darkness;

  /// The colors of the bars, each with its default.
  const NavigationColors({
    this._topBar = const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)),
    this._bottomBar = const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)),
  }) : _darkness = 0;

  const NavigationColors._({required this._topBar, required this._bottomBar, required this._darkness});

  /// The color behind the top bar.
  Color get topBar => _topBar.resolve(_darkness);

  /// The color behind the bottom bar.
  Color get bottomBar => _bottomBar.resolve(_darkness);

  NavigationColors _at(double darkness) =>
      NavigationColors._(topBar: _topBar, bottomBar: _bottomBar, darkness: darkness);
}
