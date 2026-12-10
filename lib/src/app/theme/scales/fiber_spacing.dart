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

/// The spaces of a theme, in logical pixels: around a screen, between two
/// items, inside a card.
///
/// The steps of the scale are named after their size, from [size0] to
/// [size64], and two spaces are named after their role: [padding], inside
/// an element, and [pagePadding], around the content of a screen. Every
/// space is an abstract getter: the app writes all of them in
/// `lib/src/common/theme/spacing.dart`, which `fiber create` fills with a
/// value for each, so that the app changes its rhythm in one file. The app
/// changes a value there, and adds its own as new getters:
///
/// ```dart
/// final class Spacing extends FiberSpacing {
///   const Spacing();
///
///   @override
///   double get size0 => 0;
///
///   // size4 to size64, padding, pagePadding.
///
///   double get gutter => 12;
/// }
/// ```
///
/// A screen spaces its content with them:
///
/// ```dart
/// Padding(padding: EdgeInsets.all(Theme.spacing.pagePadding), child: list);
/// SizedBox(height: Theme.spacing.size8);
/// ```
abstract base class FiberSpacing {
  /// The spaces of a theme.
  const FiberSpacing();

  /// No space.
  double get size0;

  /// The space between a title and its subtitle.
  double get size4;

  /// The space between two related elements.
  double get size8;

  /// A step between [size8] and [size16].
  double get size12;

  /// The space between two items.
  double get size16;

  /// The space between two groups of items.
  double get size24;

  /// The space between two sections.
  double get size32;

  /// A step between [size32] and [size64].
  double get size40;

  /// The space that sets a block apart, such as above an empty state.
  double get size64;

  /// The space inside an element, such as a card.
  double get padding;

  /// The space between the edges of the screen and its content, wider than
  /// [padding].
  double get pagePadding;
}
