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
/// Fiber reads no space itself, so it asks for none: every space is the
/// app's own `double` getter in `lib/src/common/theme/spacing.dart`, which
/// `fiber create` fills with a scale named after the place of each step,
/// from `none` to `massive`, not after its value, so that an app that
/// wants a `medium` of 20 changes the value and keeps the name. The app
/// changes, renames, adds or removes a space there, and its `Gap` and its
/// `Separator` follow at the next build, one constructor per space:
///
/// ```dart
/// final class Spacing extends FiberSpacing {
///   const Spacing();
///
///   double get small => 12;
///
///   double get card => 20;
/// }
///
/// Column(children: [title, const Gap.small(), subtitle]);
/// Padding(padding: EdgeInsets.all(Theme.spacing.card), child: content);
/// ```
abstract base class FiberSpacing {
  /// The spaces of a theme.
  const FiberSpacing();
}
