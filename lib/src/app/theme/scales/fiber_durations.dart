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

/// The durations of the animations of a theme, and [themeChange], the time
/// the app takes to move from the light mode to the dark mode.
///
/// Fiber asks for [themeChange] only, which it plays itself. Every other
/// duration is the app's own getter in
/// `lib/src/common/theme/durations.dart`, which `fiber create` fills with
/// a scale from `instant` to `slowest`, named after the place of each step,
/// not after its length. The app changes, renames, adds or removes a
/// duration there:
///
/// ```dart
/// final class Durations extends FiberDurations {
///   const Durations();
///
///   Duration get fast => const Duration(milliseconds: 250);
///
///   @override
///   Duration get themeChange => const Duration(milliseconds: 300);
/// }
///
/// AnimatedOpacity(opacity: opacity, duration: Theme.durations.fast, child: child);
/// ```
abstract base class FiberDurations {
  /// The durations of a theme.
  const FiberDurations();

  /// The time the screen in the old mode takes to leave when the system
  /// switches between the light and the dark mode. [Duration.zero]
  /// switches at once.
  Duration get themeChange;
}
