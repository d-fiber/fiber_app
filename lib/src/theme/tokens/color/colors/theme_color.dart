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

import 'package:fiber_app/src/theme/core/shown_theme.dart';
import 'package:fiber_app/src/theme/foundation/variants/contrast.dart';
import 'package:fiber_app/src/theme/foundation/variants/interface_level.dart';
import 'package:fiber_parity/fiber_parity.dart';
import 'package:flutter/painting.dart';

/// A color of the theme, written once for the light mode and the dark mode.
///
/// A theme declares each of its colors as a getter that gives the [color]
/// of a constant [ThemeColor]: the screen reads a plain [Color], in the
/// mode on screen, and the root of the app builds the screens again when the mode
/// changes.
///
/// ```dart
/// Color get accent => const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)).color;
///
/// Icon(Icons.star, color: Theme.colors.accent);
/// ```
///
/// A color may also change with the contrast the user asks the system for,
/// and with the level of the surface it is drawn on: [mediumContrast],
/// [highContrast] and [elevated] each give a pair of their own, and a pair
/// left out keeps this one, so that a theme writes only the colors that
/// need to change:
///
/// ```dart
/// Color get separator => const ThemeColor(
///   light: Color(0x6696969C),
///   dark: Color(0x6696969C),
///   highContrast: ThemeColor(light: Color(0xFF3C3C43), dark: Color(0xFFEBEBF5)),
///   elevated: ThemeColor(light: Color(0x6696969C), dark: Color(0x80A0A0A8)),
/// ).color;
/// ```
final class ThemeColor with Parity {
  /// The color in the light mode.
  final Color light;

  /// The color in the dark mode.
  final Color dark;

  /// The colors shown at [Contrast.medium], this color when null.
  final ThemeColor? mediumContrast;

  /// The colors shown at [Contrast.high], this color when null.
  final ThemeColor? highContrast;

  /// The colors shown on a surface at [InterfaceLevel.elevated], such
  /// as a sheet, this color when null; they may give their own contrast
  /// colors too.
  final ThemeColor? elevated;

  /// Whether the color follows the accent the user picks in the system,
  /// [light] and [dark] being shown when the system gives none.
  final bool isDynamicAccent;

  /// A color that changes with the mode, and with the contrast and the
  /// level of its surface when given colors for them.
  const ThemeColor({required this.light, required this.dark, this.mediumContrast, this.highContrast, this.elevated})
    : isDynamicAccent = false;

  /// A color that stays [color] in both modes, such as the white of a text
  /// on a button.
  const ThemeColor.both(Color color)
    : light = color,
      dark = color,
      mediumContrast = null,
      highContrast = null,
      elevated = null,
      isDynamicAccent = false;

  /// The accent color the user picks in the system, such as the accent of
  /// macOS and Windows or the colors of Material You, or [light] and [dark]
  /// where the system gives none.
  ///
  /// Until Fiber reads the accent of each system, it shows [light] and
  /// [dark].
  ///
  /// ```dart
  /// Color get primary => const ThemeColor.dynamicAccent(light: Color(0xFFFA062B), dark: Color(0xFFFF4D67)).color;
  /// ```
  const ThemeColor.dynamicAccent({required this.light, required this.dark})
    : mediumContrast = null,
      highContrast = null,
      elevated = null,
      isDynamicAccent = true;

  /// This color as the root of the app shows it now: in the light or the dark mode,
  /// at the contrast the user asks for and at the level of the surface
  /// being built.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the mode when the root of the app builds the widget
  /// again.
  Color get color {
    final shown = ShownTheme.current;
    return colorFor(isDark: shown.isDark, contrast: shown.contrast, interfaceLevel: shown.interfaceLevel);
  }

  /// This color in the dark mode when [isDark], the light one otherwise, at
  /// [contrast] and on a surface at [interfaceLevel].
  ///
  /// An [elevated] color is looked up first, then the color of the
  /// contrast, each falling back on the color around it when not given:
  ///
  /// ```dart
  /// separator.colorFor(isDark: true, contrast: Contrast.high, interfaceLevel: InterfaceLevel.base);
  /// ```
  Color colorFor({required bool isDark, required Contrast contrast, required InterfaceLevel interfaceLevel}) {
    final level = switch (interfaceLevel) {
      InterfaceLevel.base => this,
      InterfaceLevel.elevated => elevated ?? this,
    };
    final pair = switch (contrast) {
      Contrast.standard => level,
      Contrast.medium => level.mediumContrast ?? level,
      Contrast.high => level.highContrast ?? level,
    };
    return isDark ? pair.dark : pair.light;
  }

  /// This color with [opacity] times its own opacity, in both modes, at
  /// every contrast and every level.
  ///
  /// The theme writes its softer colors this way, such as a secondary text
  /// at 60% of the main one:
  ///
  /// ```dart
  /// const ThemeColor(light: Color(0xFF111827), dark: Color(0xFFF9FAFB)).withOpacity(0.6).color;
  /// ```
  ThemeColor withOpacity(double opacity) => isDynamicAccent
      ? ThemeColor.dynamicAccent(
          light: _faded(color: light, opacity: opacity),
          dark: _faded(color: dark, opacity: opacity),
        )
      : ThemeColor(
          light: _faded(color: light, opacity: opacity),
          dark: _faded(color: dark, opacity: opacity),
          mediumContrast: mediumContrast?.withOpacity(opacity),
          highContrast: highContrast?.withOpacity(opacity),
          elevated: elevated?.withOpacity(opacity),
        );

  @override
  void props(ParityProps props) => props
    ..value(name: 'light', value: light)
    ..value(name: 'dark', value: dark)
    ..value(name: 'mediumContrast', value: mediumContrast)
    ..value(name: 'highContrast', value: highContrast)
    ..value(name: 'elevated', value: elevated)
    ..value(name: 'isDynamicAccent', value: isDynamicAccent);

  static Color _faded({required Color color, required double opacity}) => color.withValues(alpha: color.a * opacity);
}
