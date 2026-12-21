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

/// A value of a generated widget of a mobile app, written for Android and
/// for iOS, such as the style of a switch.
///
/// The widgets the Fiber CLI generates into `lib/gen/widgets/` give each
/// style that differs between the two systems through it, so one build
/// serves both and follows the system `AppRoot` adapts to, as
/// `ThemeFont` does for the styles of text:
///
/// ```dart
/// static SwitchStyle standard() => MobileStyle<SwitchStyle>(ios: _iosStandard, android: _androidStandard).current;
/// ```
final class MobileStyle<T> {
  /// Builds the value on Android phones and tablets.
  final T Function() android;

  /// Builds the value on iPhones and iPads.
  final T Function() ios;

  /// A value built by [android] on Android and by [ios] on iOS.
  const MobileStyle({required this.android, required this.ios});

  /// The value on the system `AppRoot` adapts to: built by [ios] on iPhones
  /// and iPads, by [android] elsewhere.
  ///
  /// Read it in the `build` of a widget, so that it follows the system when
  /// `AppRoot` builds the widget again.
  T get current => (ShownTheme.current.platform.isApple ? ios : android)();
}
