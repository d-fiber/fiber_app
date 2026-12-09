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

/// The radii of the corners of a theme, in logical pixels.
///
/// Every radius is a getter with a default. A screen rounds its cards and
/// its buttons with them, so that the app changes its shapes in one place:
///
/// ```dart
/// BorderRadius.circular(AppTheme.radii.medium);
/// ```
///
/// An app writes its own in `lib/src/common/theme/radii.dart`: it
/// overrides the radii it changes and adds its own as new getters:
///
/// ```dart
/// final class AppRadii extends ThemeRadii {
///   const AppRadii();
///
///   @override
///   double get medium => 12;
///
///   double get avatar => 20;
/// }
///
/// AppTheme.radii.avatar;
/// ```
base class ThemeRadii {
  /// The radii of a theme, each with its default.
  const ThemeRadii();

  /// The corners of a small element, such as a badge or a check box, 4
  /// unless overridden.
  double get small => 4;

  /// The corners of a button or a field, 8 unless overridden.
  double get medium => 8;

  /// The corners of a card or a sheet, 16 unless overridden.
  double get large => 16;

  /// The corners of an element as round as its height allows, such as a
  /// chip, 999 unless overridden.
  double get full => 999;
}
