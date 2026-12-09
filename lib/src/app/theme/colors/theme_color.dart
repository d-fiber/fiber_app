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
import 'package:fiber_parity/parity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// A color of the theme, written once for the light mode and the dark mode.
///
/// A theme declares each of its colors as a getter that gives the [color]
/// of a constant [ThemeColor]: the screen reads a plain [Color], in the
/// mode on screen, and `FiberApp` builds the screens again when the mode
/// changes, moving from one color to the other.
///
/// ```dart
/// Color get accent => const ThemeColor(light: Color(0xFF7C3AED), dark: Color(0xFFA78BFA)).color;
///
/// Icon(Icons.star, color: AppTheme.colors.accent);
/// ```
final class ThemeColor with Parity {
  /// The color in the light mode.
  final Color light;

  /// The color in the dark mode.
  final Color dark;

  /// A color that changes with the mode.
  const ThemeColor({required this.light, required this.dark});

  /// A color that stays [color] in both modes, such as the white of a text
  /// on a button.
  const ThemeColor.both(Color color) : light = color, dark = color;

  /// This color in the mode `FiberApp` shows: [light] in the light mode,
  /// [dark] in the dark mode, and the colors between while the app moves
  /// from one to the other.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the mode when `FiberApp` builds the widget
  /// again.
  Color get color => resolve(ShownTheme.current.darkness);

  /// This color with [opacity] times its own opacity, in both modes.
  ///
  /// The theme writes its softer colors this way, such as a secondary text
  /// at 60% of the main one:
  ///
  /// ```dart
  /// const ThemeColor(light: Color(0xFF111827), dark: Color(0xFFF9FAFB)).withOpacity(0.6).color;
  /// ```
  ThemeColor withOpacity(double opacity) => ThemeColor(
    light: _faded(color: light, opacity: opacity),
    dark: _faded(color: dark, opacity: opacity),
  );

  /// The color shown when the app is [darkness] of the way from the light
  /// mode, 0, to the dark mode, 1.
  @internal
  Color resolve(double darkness) => switch (darkness) {
    <= 0 => light,
    >= 1 => dark,
    _ => Color.lerp(light, dark, darkness) ?? light,
  };

  @override
  void props(ParityProps props) => props
    ..value('light', light)
    ..value('dark', dark);

  static Color _faded({required Color color, required double opacity}) => color.withValues(alpha: color.a * opacity);
}
