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
/// Every radius is an abstract getter: the app writes all of them in
/// `lib/src/common/theme/radii.dart`, which `fiber create` fills with a
/// value for each, so that the app changes its shapes in one file. The app
/// changes a value there, and adds its own as new getters:
///
/// ```dart
/// final class Radii extends FiberRadii {
///   const Radii();
///
///   @override
///   double get small => 4;
///
///   // medium, large, full.
///
///   double get avatar => 20;
/// }
/// ```
///
/// A screen rounds its cards and its buttons with them:
///
/// ```dart
/// BorderRadius.circular(Theme.radii.medium);
/// ```
abstract base class FiberRadii {
  /// The radii of a theme.
  const FiberRadii();

  /// The corners of a small element, such as a badge or a check box.
  double get small;

  /// The corners of a button or a field.
  double get medium;

  /// The corners of a card or a sheet.
  double get large;

  /// The corners of an element as round as its height allows, such as a
  /// chip: a radius larger than any height.
  double get full;
}
