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

/// The durations of the animations of a theme.
///
/// Every duration has a default, and [themeChange], the time the app takes
/// to move from the light mode to the dark mode, is [slow] unless given. A
/// screen animates with them, so that the app keeps one pace:
///
/// ```dart
/// AnimatedOpacity(opacity: opacity, duration: context.theme.durations.normal, child: child);
/// ```
///
/// An app gives its own in `lib/src/common/theme/durations.dart`:
///
/// ```dart
/// final class AppDurations extends ThemeDurations {
///   const AppDurations() : super(normal: Duration(milliseconds: 200));
/// }
/// ```
base class ThemeDurations {
  /// A small change on one element, such as a pressed button, 150
  /// milliseconds unless given.
  final Duration fast;

  /// Most changes, 250 milliseconds unless given.
  final Duration normal;

  /// A change that crosses the screen, such as a sheet that opens, 400
  /// milliseconds unless given.
  final Duration slow;

  final Duration? _themeChange;

  /// The durations of a theme, each with its default.
  const ThemeDurations({
    this.fast = const Duration(milliseconds: 150),
    this.normal = const Duration(milliseconds: 250),
    this.slow = const Duration(milliseconds: 400),
    this._themeChange,
  });

  /// The time the colors take to move from one mode to the other, [slow]
  /// unless given. [Duration.zero] switches at once.
  Duration get themeChange => _themeChange ?? slow;
}
