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

import 'package:fiber_app/src/app/theme/core/shown_theme.dart';

/// A value of a mobile app written for Android and for iOS, such as a space
/// of the theme or the style of a generated widget, picked at run time for
/// the system the app shows.
///
/// The design of the app gives every value once per system. When the two
/// are the same, the generated code writes the value alone; when they
/// differ, it writes both in a constant [MobileValue] and reads [current]
/// where the value is used, so that one build serves both systems and
/// follows the one `App` adapts to, or the one a test sets with
/// `debugDefaultTargetPlatformOverride`.
///
/// A value of the theme is read in a getter of its part, which stays
/// constant:
///
/// ```dart
/// final class Spacing extends BaseSpacing {
///   const Spacing();
///
///   double get medium => const MobileValue<double>(android: 16, ios: 20).current;
/// }
/// ```
///
/// A style that reads other values of the theme, which are not constants,
/// is written as one function per system, and [current] gives the function
/// to call:
///
/// ```dart
/// static SwitchStyle standard() =>
///     const MobileValue<SwitchStyle Function()>(android: _androidStandard, ios: _iosStandard).current();
/// ```
final class MobileValue<T> {
  /// The value on Android phones and tablets.
  final T android;

  /// The value on iPhones and iPads.
  final T ios;

  /// A value that is [android] on Android and [ios] on iOS.
  const MobileValue({required this.android, required this.ios});

  /// The value on the system `App` adapts to: [ios] on iPhones and iPads,
  /// [android] elsewhere.
  ///
  /// Read it in the `build` of a widget, or in a getter the widget reads
  /// there, so that it follows the system when `App` builds the widget
  /// again.
  T get current => ShownTheme.current.platform.isApple ? ios : android;
}
