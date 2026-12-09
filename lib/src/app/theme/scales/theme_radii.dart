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
/// Every radius has a default. A screen rounds its cards and its buttons
/// with them, so that the app changes its shapes in one place:
///
/// ```dart
/// BorderRadius.circular(context.theme.radii.medium);
/// ```
///
/// An app gives its own in `lib/src/common/theme/radii.dart`, and adds
/// those it needs as getters, read like the others:
///
/// ```dart
/// final class AppRadii extends ThemeRadii {
///   const AppRadii() : super(medium: 12);
///
///   double get avatar => 20;
/// }
///
/// context.theme.radii.avatar;
/// ```
base class ThemeRadii {
  /// The corners of a small element, such as a badge or a check box, 4
  /// unless given.
  final double small;

  /// The corners of a button or a field, 8 unless given.
  final double medium;

  /// The corners of a card or a sheet, 16 unless given.
  final double large;

  /// The corners of an element as round as its height allows, such as a
  /// chip, 999 unless given.
  final double full;

  /// The radii of a theme, each with its default.
  const ThemeRadii({this.small = 4, this.medium = 8, this.large = 16, this.full = 999});
}
