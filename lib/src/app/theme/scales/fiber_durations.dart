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

/// The durations of the animations of a theme, from [instant] to [slowest],
/// and [themeChange], the time the app takes to move from the light mode to
/// the dark mode.
///
/// The steps are named after their place in the scale, not after their
/// length: an app that wants a [fast] of 220 milliseconds changes the value
/// and keeps the name, and every call site still reads right.
///
/// Every duration is an abstract getter: the app writes all of them in
/// `lib/src/common/theme/durations.dart`, which `fiber create` fills with
/// a value for each, so that the pace of the app reads in one file. The
/// app changes a value there, and adds its own as new getters:
///
/// ```dart
/// final class Durations extends FiberDurations {
///   const Durations();
///
///   @override
///   Duration get instant => const Duration(milliseconds: 50);
///
///   // fastest, faster, fast, normal, slow, slower, slowest, themeChange.
///
///   Duration get splash => const Duration(milliseconds: 1200);
/// }
/// ```
///
/// A screen animates with them, so that the app keeps one pace:
///
/// ```dart
/// AnimatedOpacity(opacity: opacity, duration: Theme.durations.fast, child: child);
/// ```
abstract base class FiberDurations {
  /// The durations of a theme.
  const FiberDurations();

  /// A change too small to animate but too abrupt to snap.
  Duration get instant;

  /// A small and frequent change, such as a pressed state.
  Duration get fastest;

  /// A change confined to one element.
  Duration get faster;

  /// Most changes.
  Duration get fast;

  /// A change that moves across more of the screen than [fast].
  Duration get normal;

  /// A change that brings content in or out of view, such as a sheet or a
  /// dialog.
  Duration get slow;

  /// A looping animation, such as the shimmer of a placeholder.
  Duration get slower;

  /// An animation meant to be noticed rather than to feel instant.
  Duration get slowest;

  /// The time the screen in the old mode takes to leave when the system
  /// switches between the light and the dark mode. [Duration.zero]
  /// switches at once.
  Duration get themeChange;
}
