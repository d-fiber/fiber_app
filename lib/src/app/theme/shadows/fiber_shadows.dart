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

/// The shadows of a theme: what a card, a raised control or a sheet over
/// the screen casts, each a list of `BoxShadow`, as a `BoxDecoration` takes
/// it for its `boxShadow`.
///
/// Fiber reads no shadow itself, so it asks for none: every shadow is the
/// app's own getter in `lib/src/common/theme/shadows.dart`, which
/// `fiber create` fills with one shadow for each height, from a card that
/// barely leaves the page to an overlay above it. A shadow takes its color
/// from the shadow colors of the theme, so that it follows the light and
/// the dark mode: the file reads the group of colors as a constant, since
/// it cannot import `theme.dart`, which imports it. The app changes,
/// renames, adds or removes a shadow there:
///
/// ```dart
/// final class Shadows extends FiberShadows {
///   const Shadows();
///
///   List<BoxShadow> get card => <BoxShadow>[
///     BoxShadow(color: const ShadowColors().secondary, offset: const Offset(0, 1), blurRadius: 3, spreadRadius: 0),
///   ];
/// }
///
/// DecoratedBox(decoration: BoxDecoration(boxShadow: Theme.shadows.card), child: content);
/// ```
abstract base class FiberShadows {
  /// The shadows of a theme.
  const FiberShadows();
}
