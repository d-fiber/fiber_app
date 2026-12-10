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

import 'package:flutter/painting.dart';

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
