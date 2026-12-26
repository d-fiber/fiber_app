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

/// The colors of the texts.
///
/// Fiber asks for [primary] only: the root of the app and the `Text` of the app
/// write every text in it unless told otherwise. The other colors are the
/// app's own getters:
///
/// ```dart
/// final class TextColors extends BaseTextColors {
///   const TextColors();
///
///   @override
///   Color get primary => const ThemeColor(light: Color(0xFF1C1D27), dark: Color(0xFFF1F2F4)).color;
///
///   Color get secondary => const ThemeColor(light: Color(0xFF797979), dark: Color(0xB3F1F2F4)).color;
/// }
/// ```
abstract base class BaseTextColors {
  /// The colors of the texts.
  const BaseTextColors();

  /// The color of the main texts, a title or a paragraph.
  Color get primary;
}
