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

/// The durations of the animations of a theme, each named after its length
/// in milliseconds, from [d50] to [d1500], and [themeChange], the time the
/// app takes to move from the light mode to the dark mode.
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
///   Duration get d50 => const Duration(milliseconds: 50);
///
///   // d100, d200, d250, d300, d500, d1000, d1500, themeChange.
///
///   Duration get splash => const Duration(milliseconds: 1200);
/// }
/// ```
///
/// A screen animates with them, so that the app keeps one pace:
///
/// ```dart
/// AnimatedOpacity(opacity: opacity, duration: Theme.durations.d250, child: child);
/// ```
abstract base class FiberDurations {
  /// The durations of a theme.
  const FiberDurations();

  /// A change too small to animate but too abrupt to snap.
  Duration get d50;

  /// A small and frequent change, such as a pressed state.
  Duration get d100;

  /// A change confined to one element.
  Duration get d200;

  /// Most changes.
  Duration get d250;

  /// A change that moves across more of the screen than [d250].
  Duration get d300;

  /// A change that brings content in or out of view, such as a sheet or a
  /// dialog.
  Duration get d500;

  /// A looping animation, such as the shimmer of a placeholder.
  Duration get d1000;

  /// An animation meant to be noticed rather than to feel instant.
  Duration get d1500;

  /// The time the screen in the old mode takes to leave when the system
  /// switches between the light and the dark mode. [Duration.zero]
  /// switches at once.
  Duration get themeChange;
}
