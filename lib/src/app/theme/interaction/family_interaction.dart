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

/// How the controls of a screen answer the user: their smallest size, the
/// colors laid over them when they are pressed, hovered or focused, and the
/// thickness of the scroll bars.
///
/// Each theme library names it `ThemeInteraction`, with the sizes of its
/// family, since a finger, a mouse and a page do not ask for the same. The
/// colors are the color of the brand, faded, unless given: 16% when
/// pressed, 8% when hovered and 12% when focused.
abstract base class FamilyInteraction {
  /// The thickness of a scroll bar, in logical pixels.
  final double scrollbarThickness;

  final ThemeScreen _screen;
  final ThemeColor? _pressed;
  final ThemeColor? _hovered;
  final ThemeColor? _focused;

  /// The interaction on the screen the theme shows.
  const FamilyInteraction(
    this._screen, {
    required this.scrollbarThickness,
    this._pressed,
    this._hovered,
    this._focused,
  });

  /// The smallest side of a control the user taps or clicks, in logical
  /// pixels, on the system the app runs on.
  double get minTarget;

  /// Whether the user points with a mouse, which hovers over the controls
  /// before clicking them: on a computer and in a browser.
  bool get hasPointer;

  /// The color laid over a control while it is pressed.
  Color get pressed => resolve(_pressed ?? _screen.brand.withOpacity(0.16));

  /// The color laid over a control while the mouse is over it.
  Color get hovered => resolve(_hovered ?? _screen.brand.withOpacity(0.08));

  /// The color laid over a control that has the focus of the keyboard.
  Color get focused => resolve(_focused ?? _screen.brand.withOpacity(0.12));

  /// The screen this interaction is shown on, whose system gives the
  /// smallest size of a control.
  @protected
  ThemeScreen get screen => _screen;

  /// [color] in the mode on screen, for a color the app adds:
  ///
  /// ```dart
  /// Color get dragged => resolve(const ThemeColor(light: Color(0x14000000), dark: Color(0x14FFFFFF)));
  /// ```
  @protected
  Color resolve(ThemeColor color) => _screen.resolve(color);
}
