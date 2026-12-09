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
/// in milliseconds, from [d50] to [d1500].
///
/// Every duration has a default, and [themeChange], the time the app takes
/// to move from the light mode to the dark mode, is [d300] unless given. A
/// screen animates with them, so that the app keeps one pace:
///
/// ```dart
/// AnimatedOpacity(opacity: opacity, duration: context.theme.durations.d250, child: child);
/// ```
///
/// An app gives its own in `lib/src/common/theme/durations.dart`, and adds
/// those it needs as getters, read like the others:
///
/// ```dart
/// final class AppDurations extends ThemeDurations {
///   const AppDurations() : super(themeChange: const Duration(milliseconds: 500));
///
///   Duration get splash => const Duration(milliseconds: 1200);
/// }
///
/// context.theme.durations.splash;
/// ```
base class ThemeDurations {
  /// A change too small to animate but too abrupt to snap, 50 milliseconds
  /// unless given.
  final Duration d50;

  /// A small and frequent change, such as a pressed state, 100
  /// milliseconds unless given.
  final Duration d100;

  /// A change confined to one element, 200 milliseconds unless given.
  final Duration d200;

  /// Most changes, 250 milliseconds unless given.
  final Duration d250;

  /// A change that moves across more of the screen than [d250], 300
  /// milliseconds unless given.
  final Duration d300;

  /// A change that brings content in or out of view, such as a sheet or a
  /// dialog, 500 milliseconds unless given.
  final Duration d500;

  /// A looping animation, such as the shimmer of a placeholder, 1 second
  /// unless given.
  final Duration d1000;

  /// An animation meant to be noticed rather than to feel instant, 1.5
  /// seconds unless given.
  final Duration d1500;

  final Duration? _themeChange;

  /// The durations of a theme, each with its default.
  const ThemeDurations({
    this.d50 = const Duration(milliseconds: 50),
    this.d100 = const Duration(milliseconds: 100),
    this.d200 = const Duration(milliseconds: 200),
    this.d250 = const Duration(milliseconds: 250),
    this.d300 = const Duration(milliseconds: 300),
    this.d500 = const Duration(milliseconds: 500),
    this.d1000 = const Duration(milliseconds: 1000),
    this.d1500 = const Duration(milliseconds: 1500),
    this._themeChange,
  });

  /// The time the colors take to move from one mode to the other, [d300]
  /// unless given. [Duration.zero] switches at once.
  Duration get themeChange => _themeChange ?? d300;
}
