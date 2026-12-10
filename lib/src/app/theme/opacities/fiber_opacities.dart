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

/// The opacities of a theme, from 0, invisible, to 1, opaque: how much a
/// disabled control fades, how dark the veil under a dialog is, how strong
/// a color laid over a selection shows.
///
/// Fiber reads no opacity itself, so it asks for none: every opacity is the
/// app's own getter in `lib/src/common/theme/opacities.dart`, which
/// `fiber create` fills with the values of the guidelines of the family. A
/// color of the theme derived from another one reads its opacity there as
/// a constant, since `colors.dart` cannot import `theme.dart`, which
/// imports it. The app changes, renames, adds or removes an opacity there:
///
/// ```dart
/// final class Opacities extends FiberOpacities {
///   const Opacities();
///
///   double get disabled => 0.38;
/// }
///
/// Opacity(opacity: Theme.opacities.disabled, child: button);
/// ```
///
/// In `colors.dart`:
///
/// ```dart
/// Color get highlight => primary.withValues(alpha: const Opacities().highlight);
/// ```
abstract base class FiberOpacities {
  /// The opacities of a theme.
  const FiberOpacities();
}
