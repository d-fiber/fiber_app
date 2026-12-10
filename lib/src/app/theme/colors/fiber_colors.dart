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

/// The colors of what the user acts on: a filled button, a link, a selected
/// item.
///
/// ```dart
/// final class ActionColors extends FiberActionColors {
///   const ActionColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFFFA062B), dark: Color(0xFFFA062B)).color;
///
///   @override
///   Color get onPrimary => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFFFFFFFF)).color;
///
///   @override
///   Color get link => const ThemeColor(light: Color(0xFF1680D1), dark: Color(0xFF1680D1)).color;
///
///   @override
///   Color get highlight => primary.withAlpha(125);
/// }
/// ```
abstract base class FiberActionColors {
  /// The colors of the actions.
  const FiberActionColors();

  /// The color of the main action of a screen, such as the background of a
  /// filled button: the color of the brand.
  Color get primary;

  /// The color of what sits on [primary], such as the label of a filled
  /// button.
  Color get onPrimary;

  /// The color of a text the user taps, such as a link.
  Color get link;

  /// The color behind a pressed or a selected item, often [primary] at an
  /// alpha of 125 out of 255, so that it follows the brand:
  ///
  /// ```dart
  /// @override
  /// Color get highlight => primary.withAlpha(125);
  /// ```
  Color get highlight;
}

/// The colors behind the screens and their sections.
///
/// ```dart
/// final class BackgroundColors extends FiberBackgroundColors {
///   const BackgroundColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFFF2F1F6), dark: Color(0xFF0B0B0C)).color;
///
///   @override
///   Color get secondary => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
/// }
/// ```
abstract base class FiberBackgroundColors {
  /// The colors of the backgrounds.
  const FiberBackgroundColors();

  /// The color behind a whole screen, which `FiberApp` paints behind every
  /// page.
  Color get primary;

  /// The color behind a section raised above [primary], such as a sheet.
  Color get secondary;
}

/// The colors of the texts. `FiberApp` writes every text in [primary]
/// unless told otherwise.
///
/// ```dart
/// final class TextColors extends FiberTextColors {
///   const TextColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFF1C1D27), dark: Color(0xFFF1F2F4)).color;
///
///   // secondary, tertiary, placeholder.
/// }
/// ```
abstract base class FiberTextColors {
  /// The colors of the texts.
  const FiberTextColors();

  /// The color of the main texts, a title or a paragraph.
  Color get primary;

  /// The color of a text that goes with a main one, such as a subtitle.
  Color get secondary;

  /// The color of the least important texts, such as a disabled label.
  Color get tertiary;

  /// The color of the hint of an empty field.
  Color get placeholder;
}

/// The colors of the states a screen reports: an error, a success, a
/// warning and a piece of information.
///
/// ```dart
/// final class FeedbackColors extends FiberFeedbackColors {
///   const FeedbackColors();
///
///   @override
///   Color get error => const ThemeColor(light: Color(0xFFE34F45), dark: Color(0xFFE34F45)).color;
///
///   // success, warning, info.
/// }
/// ```
abstract base class FiberFeedbackColors {
  /// The colors of the states.
  const FiberFeedbackColors();

  /// The color of a failure, such as the message of a field the user got
  /// wrong.
  Color get error;

  /// The color of a success, such as a banner that confirms a payment.
  Color get success;

  /// The color of what needs attention without being a failure.
  Color get warning;

  /// The color of a neutral piece of information.
  Color get info;
}

/// The colors of the borders and of the lines between two items.
///
/// ```dart
/// final class OutlineColors extends FiberOutlineColors {
///   const OutlineColors();
///
///   @override
///   Color get border => const ThemeColor(light: Color(0xFFDCDEDE), dark: Color(0xFF333333)).color;
///
///   @override
///   Color get separator => const ThemeColor(light: Color(0x6696969C), dark: Color(0xFF2B303B)).color;
/// }
/// ```
abstract base class FiberOutlineColors {
  /// The colors of the outlines.
  const FiberOutlineColors();

  /// The color of the border of an element, such as a text field.
  Color get border;

  /// The color of the thin line between two items of a list.
  Color get separator;
}

/// The colors of the shadows.
///
/// ```dart
/// final class ShadowColors extends FiberShadowColors {
///   const ShadowColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0x32000000), dark: Color(0x32000000)).color;
///
///   @override
///   Color get secondary => const ThemeColor(light: Color(0x1A000000), dark: Color(0x00000000)).color;
/// }
/// ```
abstract base class FiberShadowColors {
  /// The colors of the shadows.
  const FiberShadowColors();

  /// The color of a marked shadow, under an element that floats.
  Color get primary;

  /// The color of a light shadow, under a card that rests on its
  /// background, often transparent in the dark mode, where a shadow hardly
  /// shows.
  Color get secondary;
}

/// The colors of the cards and of the filled controls.
///
/// ```dart
/// final class SurfaceColors extends FiberSurfaceColors {
///   const SurfaceColors();
///
///   @override
///   Color get section => const ThemeColor(light: Color(0xFFFFFFFF), dark: Color(0xFF1C1C1E)).color;
///
///   // fill, inactive.
/// }
/// ```
abstract base class FiberSurfaceColors {
  /// The colors of the surfaces.
  const FiberSurfaceColors();

  /// The color of a card or of a section of a list.
  Color get section;

  /// The color of a filled control, such as the selected segment of a
  /// segmented control.
  Color get fill;

  /// The color of a disabled control.
  Color get inactive;
}

/// The colors of the top bar and of the bottom bar.
///
/// ```dart
/// final class NavigationColors extends FiberNavigationColors {
///   const NavigationColors();
///
///   @override
///   Color get topBar => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
///
///   @override
///   Color get bottomBar => const ThemeColor(light: Color(0xFFFCFAFC), dark: Color(0xFF252525)).color;
/// }
/// ```
abstract base class FiberNavigationColors {
  /// The colors of the bars.
  const FiberNavigationColors();

  /// The color behind the top bar.
  Color get topBar;

  /// The color behind the bottom bar.
  Color get bottomBar;
}
