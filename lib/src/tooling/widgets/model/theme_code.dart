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

/// A value of the theme a generated widget falls back on when a screen gives
/// none, such as the color of a text.
///
/// The reader finds each in the theme of the app, and a theme may lack one:
/// the widget then leaves the value to its primitive, or asks the screen for
/// it.
///
/// ```dart
/// theme.codeOf(ThemeCode.textColor); // 'Theme.colors.text.primary'
/// ```
enum ThemeCode {
  /// The color of a text, the `text.primary` of the colors.
  textColor,

  /// The color of a link, the `action.link` of the colors, else their
  /// `action.primary`.
  linkColor,

  /// The color of a separator, the `outline.separator` of the colors.
  separatorColor,

  /// The thickness of a separator, the first width of the borders.
  separatorThickness,

  /// The size of an icon, the `standard` of the icon sizes.
  iconSize,
}
