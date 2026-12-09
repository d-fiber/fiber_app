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
/// Every duration is a getter with a default, and [themeChange], the time
/// the app takes to move from the light mode to the dark mode, is [d300]
/// unless overridden. A screen animates with them, so that the app keeps
/// one pace:
///
/// ```dart
/// AnimatedOpacity(opacity: opacity, duration: AppTheme.durations.d250, child: child);
/// ```
///
/// An app writes its own in `lib/src/common/theme/durations.dart`: it
/// overrides the durations it changes and adds its own as new getters:
///
/// ```dart
/// final class AppDurations extends ThemeDurations {
///   const AppDurations();
///
///   @override
///   Duration get themeChange => const Duration(milliseconds: 500);
///
///   Duration get splash => const Duration(milliseconds: 1200);
/// }
///
/// AppTheme.durations.splash;
/// ```
base class ThemeDurations {
  /// The durations of a theme, each with its default.
  const ThemeDurations();

  /// A change too small to animate but too abrupt to snap, 50 milliseconds
  /// unless overridden.
  Duration get d50 => const Duration(milliseconds: 50);

  /// A small and frequent change, such as a pressed state, 100
  /// milliseconds unless overridden.
  Duration get d100 => const Duration(milliseconds: 100);

  /// A change confined to one element, 200 milliseconds unless overridden.
  Duration get d200 => const Duration(milliseconds: 200);

  /// Most changes, 250 milliseconds unless overridden.
  Duration get d250 => const Duration(milliseconds: 250);

  /// A change that moves across more of the screen than [d250], 300
  /// milliseconds unless overridden.
  Duration get d300 => const Duration(milliseconds: 300);

  /// A change that brings content in or out of view, such as a sheet or a
  /// dialog, 500 milliseconds unless overridden.
  Duration get d500 => const Duration(milliseconds: 500);

  /// A looping animation, such as the shimmer of a placeholder, 1 second
  /// unless overridden.
  Duration get d1000 => const Duration(milliseconds: 1000);

  /// An animation meant to be noticed rather than to feel instant, 1.5
  /// seconds unless overridden.
  Duration get d1500 => const Duration(milliseconds: 1500);

  /// The time the screen in the old mode takes to leave when the system
  /// switches between the light and the dark mode, [d300] unless
  /// overridden. [Duration.zero] switches at once.
  Duration get themeChange => d300;
}
