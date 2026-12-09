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
import 'package:fiber_app/src/app/theme/shown_theme.dart';
import 'package:flutter/widgets.dart';

/// The colors of a theme, in eight families, each read by its role rather
/// than by its value: `AppTheme.colors.text.primary`, not "dark grey".
///
/// Each family is a class whose colors are getters. Three are required,
/// since no default could match a brand: the `primary` of [action], of
/// [background] and of [text], abstract getters the app must override.
/// Every other color has a default, in the light and the dark mode, and is
/// overridden only to change it. A color of the app's own is a new getter.
///
/// An app writes its colors in `lib/src/common/theme/colors.dart`: one
/// class for the theme, and one for each family it changes, each color the
/// [ThemeColor.color] of a constant. A family typed with the app's own
/// class, such as `AppActionColors get action`, gives the colors the app
/// adds to it as typed as the others:
///
/// ```dart
/// final class AppColors extends ThemeColors {
///   const AppColors();
///
///   @override
///   AppActionColors get action => const AppActionColors();
///
///   @override
///   AppBackgroundColors get background => const AppBackgroundColors();
///
///   @override
///   AppTextColors get text => const AppTextColors();
///
///   Color get accent => const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)).color;
/// }
///
/// final class AppActionColors extends ActionColors {
///   const AppActionColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8)).color;
/// }
/// ```
///
/// A screen reads them through the `AppTheme` of the app, with no
/// `BuildContext`, in the mode on screen:
///
/// ```dart
/// Text('Saved', style: TextStyle(color: AppTheme.colors.feedback.success));
/// Icon(Icons.star, color: AppTheme.colors.accent);
/// ```
abstract base class ThemeColors {
  /// The colors of a theme.
  const ThemeColors();

  /// The colors of what the user acts on: a button, a link.
  ActionColors get action;

  /// The colors behind the screens and their sections.
  BackgroundColors get background;

  /// The colors of the texts.
  TextColors get text;

  /// The colors of the states: an error, a success, a warning, a piece of
  /// information.
  FeedbackColors get feedback => const FeedbackColors();

  /// The colors of the borders and the lines between two items.
  OutlineColors get outline => const OutlineColors();

  /// The colors of the shadows.
  ShadowColors get shadow => const ShadowColors();

  /// The colors of the cards and of the filled controls.
  SurfaceColors get surface => const SurfaceColors();

  /// The colors of the top bar and of the bottom bar.
  NavigationColors get navigation => const NavigationColors();

  /// Whether the dark colors show, past the middle of the animation when
  /// the mode changes.
  bool get isDark => ShownTheme.current.isDark;

  /// [isDark] as Flutter names it, for a widget of Flutter that asks for it:
  ///
  /// ```dart
  /// ThemeData(brightness: AppTheme.colors.brightness);
  /// ```
  Brightness get brightness => isDark ? Brightness.dark : Brightness.light;
}

/// The colors of what the user acts on: a filled button, a link, a selected
/// item.
///
/// [primary] is required: it is the color of the brand. The others have
/// defaults: [onPrimary] is white and [link] a blue, `0xFF1680D1`, in both
/// modes.
///
/// ```dart
/// final class AppActionColors extends ActionColors {
///   const AppActionColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFF4F46E5), dark: Color(0xFF818CF8)).color;
///
///   @override
///   Color get link => const ThemeColor(light: Color(0xFF2563EB), dark: Color(0xFF60A5FA)).color;
/// }
/// ```
abstract base class ActionColors {
  /// The colors of the actions.
  const ActionColors();

  /// The color of the main action of a screen, such as the background of a
  /// filled button.
  Color get primary;

  /// The color of what sits on [primary], such as the label of a filled
  /// button.
  Color get onPrimary => const Color(0xFFFFFFFF);

  /// The color of a text the user taps, such as a link.
  Color get link => const Color(0xFF1680D1);

  /// [primary] at an alpha of 125 out of 255, behind a pressed or a
  /// selected item. It follows [primary] unless overridden.
  Color get highlight => primary.withAlpha(125);
}

/// The colors behind the screens and their sections.
///
/// [primary] is required. [secondary], the color of a section raised above
/// it, is `0xFFFCFAFC` in the light mode and `0xFF252525` in the dark mode
/// unless overridden.
///
/// ```dart
/// final class AppBackgroundColors extends BackgroundColors {
///   const AppBackgroundColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFFF8FAFC), dark: Color(0xFF0B1120)).color;
/// }
/// ```
abstract base class BackgroundColors {
  /// The colors of the backgrounds.
  const BackgroundColors();

  /// The color behind a whole screen, which `FiberApp` paints behind every
  /// page.
  Color get primary;

  /// The color behind a section raised above [primary], such as a sheet.
  Color get secondary => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
}

/// The colors of the texts.
///
/// [primary] is required: `FiberApp` writes every text in it unless told
/// otherwise. The others are greys made for both modes unless overridden:
/// [secondary] `0xFF797979` and `0xB3F1F2F4`, [tertiary] `0xFFCDCCCE` and
/// `0xFF5A5960`, [placeholder] `0xFF8B8B90` and `0xFF7D7D80`.
///
/// ```dart
/// final class AppTextColors extends TextColors {
///   const AppTextColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFF0F172A), dark: Color(0xFFF1F5F9)).color;
/// }
/// ```
abstract base class TextColors {
  /// The colors of the texts.
  const TextColors();

  /// The color of the main texts, a title or a paragraph.
  Color get primary;

  /// The color of a text that goes with a main one, such as a subtitle.
  Color get secondary => const ThemeColor(light: Color(0xFF797979), dark: Color(0xB3F1F2F4)).color;

  /// The color of the least important texts, such as a disabled label.
  Color get tertiary => const ThemeColor(light: Color(0xFFCDCCCE), dark: Color(0xFF5A5960)).color;

  /// The color of the hint of an empty field.
  Color get placeholder => const ThemeColor(light: Color(0xFF8B8B90), dark: Color(0xFF7D7D80)).color;
}

/// The colors of the states a screen reports: red for an error, green for a
/// success, orange for a warning and blue for a piece of information,
/// unless overridden.
///
/// ```dart
/// final class AppFeedbackColors extends FeedbackColors {
///   const AppFeedbackColors();
///
///   @override
///   Color get error => const ThemeColor(light: Color(0xFFDC2626), dark: Color(0xFFF87171)).color;
/// }
/// ```
base class FeedbackColors {
  /// The colors of the states, each with its default.
  const FeedbackColors();

  /// The color of a failure, such as the message of a field the user got
  /// wrong.
  Color get error => const Color(0xFFE34F45);

  /// The color of a success, such as a banner that confirms a payment.
  Color get success => const Color(0xFF34C175);

  /// The color of what needs attention without being a failure.
  Color get warning => const Color(0xFFFD7F2B);

  /// The color of a neutral piece of information.
  Color get info => const ThemeColor(light: Color(0xFF007AFF), dark: Color(0xFF5AC8FA)).color;
}

/// The colors of the borders and of the lines between two items, light
/// greys unless overridden.
///
/// ```dart
/// final class AppOutlineColors extends OutlineColors {
///   const AppOutlineColors();
///
///   @override
///   Color get border => const ThemeColor(light: Color(0xFFE2E8F0), dark: Color(0xFF334155)).color;
/// }
/// ```
base class OutlineColors {
  /// The colors of the outlines, each with its default.
  const OutlineColors();

  /// The color of the border of an element, such as a text field.
  Color get border => const ThemeColor(light: Color(0xFFDCDEDE), dark: Color(0xFF333333)).color;

  /// The color of the thin line between two items of a list.
  Color get separator => const ThemeColor(light: Color(0x6696969C), dark: Color(0xFF2B303B)).color;
}

/// The colors of the shadows, translucent blacks unless overridden.
///
/// ```dart
/// final class AppShadowColors extends ShadowColors {
///   const AppShadowColors();
///
///   @override
///   Color get primary => const Color(0x40000000);
/// }
/// ```
base class ShadowColors {
  /// The colors of the shadows, each with its default.
  const ShadowColors();

  /// The color of a marked shadow, under an element that floats.
  Color get primary => const Color(0x32000000);

  /// The color of a light shadow, under a card that rests on its
  /// background. It is transparent in the dark mode unless overridden,
  /// where a shadow hardly shows.
  Color get secondary => const ThemeColor(light: Color(0x1A000000), dark: Color(0x00000000)).color;
}

/// The colors of the cards and of the filled controls, unless overridden.
///
/// ```dart
/// final class AppSurfaceColors extends SurfaceColors {
///   const AppSurfaceColors();
///
///   @override
///   Color get section => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1E293B)).color;
/// }
/// ```
base class SurfaceColors {
  /// The colors of the surfaces, each with its default.
  const SurfaceColors();

  /// The color of a card or of a section of a list.
  Color get section => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1C1C1E)).color;

  /// The color of a filled control, such as the selected segment of a
  /// segmented control.
  Color get fill => const ThemeColor(light: Color(0x1E767680), dark: Color(0x3D767680)).color;

  /// The color of a disabled control.
  Color get inactive => const Color(0xFFBBBCC1);
}

/// The colors of the top bar and of the bottom bar, `0xFFFCFAFC` in the
/// light mode and `0xFF252525` in the dark mode unless overridden.
///
/// ```dart
/// final class AppNavigationColors extends NavigationColors {
///   const AppNavigationColors();
///
///   @override
///   Color get topBar => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF111827)).color;
/// }
/// ```
base class NavigationColors {
  /// The colors of the bars, each with its default.
  const NavigationColors();

  /// The color behind the top bar.
  Color get topBar => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;

  /// The color behind the bottom bar.
  Color get bottomBar => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
}
