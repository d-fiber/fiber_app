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

/// The values of the theme a widget gets one constructor for: the styles of
/// the fonts, the spaces of the spacing or the icons of the family.
///
/// ```dart
/// ValueSource.fonts.type; // 'TextStyle'
/// ```
enum ValueSource {
  /// The styles of text of the fonts, read by a private function each.
  fonts(type: 'TextStyle', functionPrefix: '_font'),

  /// The spaces of the spacing, read by a private function each.
  spaces(type: 'double', functionPrefix: '_space'),

  /// The icons of the `FamilyIcons` of the family, each a constant.
  icons(type: 'FamilyIcon', functionPrefix: null);

  /// The type of a value.
  final String type;

  /// The start of the name of the private function that reads a value,
  /// null for a constant the constructor names directly.
  final String? functionPrefix;

  /// The values of a source.
  const ValueSource({required this.type, required this.functionPrefix});

  /// Whether a value is read by a function each time the widget builds,
  /// which follows the mode on screen.
  bool get isRead => functionPrefix != null;
}
