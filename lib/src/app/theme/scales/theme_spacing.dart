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
/// Every space has a default, from [extraSmall], 4, to [huge], 48, and
/// [page], the space around the content of a screen, is [medium] unless
/// given. A screen spaces its content with them, so that the app changes
/// its rhythm in one place:
///
/// ```dart
/// Padding(padding: EdgeInsets.all(context.theme.spacing.page), child: list);
/// SizedBox(height: context.theme.spacing.small);
/// ```
///
/// An app gives its own in `lib/src/common/theme/spacing.dart`:
///
/// ```dart
/// final class AppSpacing extends ThemeSpacing {
///   const AppSpacing() : super(page: 20);
/// }
/// ```
base class ThemeSpacing {
  /// The space between a title and its subtitle, 4 unless given.
  final double extraSmall;

  /// The space between two related elements, 8 unless given.
  final double small;

  /// The space between two items, or inside a card, 16 unless given.
  final double medium;

  /// The space between two groups of items, 24 unless given.
  final double large;

  /// The space between two sections, 32 unless given.
  final double extraLarge;

  /// The space that sets a block apart, such as above an empty state, 48
  /// unless given.
  final double huge;

  final double? _page;

  /// The spaces of a theme, each with its default.
  const ThemeSpacing({
    this.extraSmall = 4,
    this.small = 8,
    this.medium = 16,
    this.large = 24,
    this.extraLarge = 32,
    this.huge = 48,
    this._page,
  });

  /// The space between the edges of the screen and its content, [medium]
  /// unless given.
  double get page => _page ?? medium;
}
