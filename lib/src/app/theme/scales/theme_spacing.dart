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
/// Every space is a getter with a default. The steps of the scale are
/// named after their size, from [size0] to [size64], and two spaces are
/// named after their role: [padding], inside an element, and
/// [pagePadding], around the content of a screen. A screen spaces its
/// content with them, so that the app changes its rhythm in one place:
///
/// ```dart
/// Padding(padding: EdgeInsets.all(AppTheme.spacing.pagePadding), child: list);
/// SizedBox(height: AppTheme.spacing.size8);
/// ```
///
/// An app writes its own in `lib/src/common/theme/spacing.dart`: it
/// overrides the spaces it changes and adds its own as new getters:
///
/// ```dart
/// final class AppSpacing extends ThemeSpacing {
///   const AppSpacing();
///
///   @override
///   double get pagePadding => 20;
///
///   double get gutter => 12;
/// }
///
/// AppTheme.spacing.gutter;
/// ```
base class ThemeSpacing {
  /// The spaces of a theme, each with its default.
  const ThemeSpacing();

  /// No space.
  double get size0 => 0;

  /// The space between a title and its subtitle, 4 unless overridden.
  double get size4 => 4;

  /// The space between two related elements, 8 unless overridden.
  double get size8 => 8;

  /// 12 unless overridden.
  double get size12 => 12;

  /// The space between two items, 16 unless overridden.
  double get size16 => 16;

  /// The space between two groups of items, 24 unless overridden.
  double get size24 => 24;

  /// The space between two sections, 32 unless overridden.
  double get size32 => 32;

  /// 40 unless overridden.
  double get size40 => 40;

  /// The space that sets a block apart, such as above an empty state, 64
  /// unless overridden.
  double get size64 => 64;

  /// The space inside an element, such as a card, 10 unless overridden.
  double get padding => 10;

  /// The space between the edges of the screen and its content, wider than
  /// [padding], 16 unless overridden.
  double get pagePadding => 16;
}
