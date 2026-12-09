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

import 'package:fiber_app/src/app/theme/interaction/family_interaction.dart';

/// How the controls of the app answer a finger, as `context.theme`
/// gives it: their smallest size, the colors laid over them when they are
/// pressed or focused, and the thickness of the scroll bars.
///
/// Every value has a default: a control is at least 48 pixels on Android
/// and 44 on iOS, as each system asks, and the scroll bars are 4 pixels
/// thin. The colors are the color of the brand, faded: 16% when pressed and
/// 12% when focused. A finger does not hover, so the hovered color only
/// shows with the pointer of a tablet.
///
/// An app writes its own in `lib/src/common/theme/interaction.dart`. Its
/// constructor takes the screen the theme shows and hands it on, and a
/// value of its own is a getter, read like the others:
///
/// ```dart
/// final class AppInteraction extends ThemeInteraction {
///   const AppInteraction(super.screen) : super(pressed: const ThemeColor.both(Color(0x29000000)));
///
///   double get swipeThreshold => 64;
/// }
///
/// SizedBox.square(dimension: context.theme.interaction.minTarget, child: icon);
/// ```
base class ThemeInteraction extends FamilyInteraction {
  /// The smallest side of a control on Android.
  final double androidTarget;

  /// The smallest side of a control on iOS.
  final double iosTarget;

  /// The interaction of the app on the screen the theme shows, each value
  /// with its default.
  const ThemeInteraction(
    super.screen, {
    this.androidTarget = 48,
    this.iosTarget = 44,
    super.pressed,
    super.focused,
    super.scrollbarThickness = 4,
  });

  @override
  double get minTarget => screen.platform.isApple ? iosTarget : androidTarget;

  @override
  bool get hasPointer => false;
}
