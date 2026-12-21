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

import 'package:fiber_app/src/app/platform/device_platform.dart';
import 'package:fiber_app/src/app/theme/core/shown_theme.dart';
import 'package:fiber_app/src/app/theme/typography/font.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/painting.dart';

/// A style of text of the theme of a desktop app, written for macOS, for
/// Windows and for Linux.
///
/// A theme declares each of its styles as a getter that gives the [style]
/// of a constant [ThemeFont]: the screen reads a plain [TextStyle], the one
/// of the computer the app runs on, in the family of the theme unless the
/// [Font] names its own. Most styles are the same on the three systems,
/// and are written once with [ThemeFont.all]; a style that reads small in
/// the font of Windows or Linux is written for each:
///
/// ```dart
/// TextStyle get body1 => const ThemeFont(
///   macos: Font(size: 13, weight: FontWeight.w400, height: 16 / 13, letterSpacing: 0),
///   windows: Font(size: 14, weight: FontWeight.w400, height: 20 / 14, letterSpacing: 0),
///   linux: Font(size: 14, weight: FontWeight.w400, height: 20 / 14, letterSpacing: 0),
/// ).style;
///
/// TextStyle get title1 =>
///     const ThemeFont.all(Font(size: 22, weight: FontWeight.w400, height: 26 / 22, letterSpacing: 0)).style;
/// ```
final class ThemeFont with Parity {
  /// The style on Macs.
  final Font macos;

  /// The style on PCs running Windows.
  final Font windows;

  /// The style on PCs running Linux.
  final Font linux;

  /// A style that differs between macOS, Windows and Linux.
  const ThemeFont({required this.macos, required this.windows, required this.linux});

  /// A style that is [font] on macOS, Windows and Linux.
  const ThemeFont.all(Font font) : macos = font, windows = font, linux = font;

  /// This style on the system `Desktop` adapts to: [macos] on a Mac,
  /// [windows] on Windows, [linux] on Linux.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the theme when `Desktop` builds the widget
  /// again.
  TextStyle get style => switch (ShownTheme.current.platform) {
    DevicePlatform.macos || DevicePlatform.ios => macos,
    DevicePlatform.windows || DevicePlatform.android => windows,
    DevicePlatform.linux => linux,
  }.shownStyle;

  @override
  void props(ParityProps props) => props
    ..value('macos', macos)
    ..value('windows', windows)
    ..value('linux', linux);
}
