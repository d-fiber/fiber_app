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

import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/src/app/theme/typography/font.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/painting.dart';

/// A style of text of the theme of a mobile app, written for Android and
/// for iOS.
///
/// A theme declares each of its styles as a getter that gives the [style]
/// of a constant [ThemeFont]: the screen reads a plain [TextStyle], the
/// [android] one on Android and the [ios] one on iPhones and iPads, in the
/// family of the theme unless the [Font] names its own. Most styles are
/// the same on both, and are written once with [ThemeFont.all]:
///
/// ```dart
/// TextStyle get title1 => const ThemeFont(
///   android: Font(size: 28, weight: FontWeight.w700, height: 33 / 28, letterSpacing: 0),
///   ios: Font(size: 28, weight: FontWeight.w700, height: 34 / 28, letterSpacing: 0.36),
/// ).style;
///
/// TextStyle get body1 =>
///     const ThemeFont.all(Font(size: 17, weight: FontWeight.w400, height: 22 / 17, letterSpacing: 0)).style;
/// ```
final class ThemeFont with Parity {
  /// The style on Android phones and tablets.
  final Font android;

  /// The style on iPhones and iPads.
  final Font ios;

  /// A style that differs between Android and iOS.
  const ThemeFont({required this.android, required this.ios});

  /// A style that is [font] on Android and on iOS.
  const ThemeFont.all(Font font) : android = font, ios = font;

  /// This style on the system `AppRoot` adapts to: [ios] on iPhones and
  /// iPads, [android] elsewhere.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the theme when `AppRoot` builds the widget
  /// again.
  TextStyle get style => (ShownTheme.current.platform.isApple ? ios : android).shownStyle;

  @override
  void props(ParityProps props) => props
    ..value('android', android)
    ..value('ios', ios);
}
