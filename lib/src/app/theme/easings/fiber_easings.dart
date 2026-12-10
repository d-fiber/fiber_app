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

/// The easings of a theme: the curves its animations follow, how they leave
/// and how they land, which a `curve:` takes next to a duration of the
/// theme.
///
/// The part is named `Easings`, not `Curves`, so that the class of the app
/// leaves the `Curves` of Flutter in reach. Fiber reads no easing itself,
/// so it asks for none: every easing is the app's own getter in
/// `lib/src/common/theme/easings.dart`, which `fiber create` fills with the
/// curves of the guidelines of the family, each written as its `Cubic`, so
/// that the file shows the curve it gives. The app changes, renames, adds
/// or removes an easing there:
///
/// ```dart
/// final class Easings extends FiberEasings {
///   const Easings();
///
///   Curve get standard => const Cubic(0.2, 0, 0, 1);
/// }
///
/// AnimatedOpacity(opacity: opacity, duration: Theme.durations.fast, curve: Theme.easings.standard, child: child);
/// ```
abstract base class FiberEasings {
  /// The easings of a theme.
  const FiberEasings();
}
