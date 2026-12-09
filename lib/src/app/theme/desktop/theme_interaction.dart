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

/// How the controls of the app answer a mouse and a keyboard, as
/// `context.theme` gives it: their smallest size, the colors laid over
/// them when they are pressed, hovered or focused, and the thickness of the
/// scroll bars.
///
/// Every value has a default: a control is at least 28 pixels on macOS and
/// 32 on Windows and Linux, denser than on a phone, and the scroll bars are
/// 8 pixels thick. The colors are the color of the brand, faded: 16% when
/// pressed, 8% when hovered and 12% when focused.
///
/// An app writes its own in `lib/src/common/theme/interaction.dart`. Its
/// constructor takes the screen the theme shows and hands it on, and a
/// value of its own is a getter, read like the others:
///
/// ```dart
/// final class AppInteraction extends ThemeInteraction {
///   const AppInteraction(super.screen)
///     : super(hovered: const ThemeColor(light: Color(0x0F000000), dark: Color(0x14FFFFFF)));
///
///   double get dragThreshold => 4;
/// }
///
/// ColoredBox(color: context.theme.interaction.hovered, child: row);
/// ```
base class ThemeInteraction extends FamilyInteraction {
  /// The smallest side of a control on macOS.
  final double macosTarget;

  /// The smallest side of a control on Windows and Linux.
  final double target;

  /// The interaction of the app on the screen the theme shows, each value
  /// with its default.
  const ThemeInteraction(
    super.screen, {
    this.macosTarget = 28,
    this.target = 32,
    super.pressed,
    super.hovered,
    super.focused,
    super.scrollbarThickness = 8,
  });

  @override
  double get minTarget => screen.platform.isApple ? macosTarget : target;

  @override
  bool get hasPointer => true;
}
