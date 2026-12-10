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
import 'package:flutter/foundation.dart';

/// How the controls of the app answer a mouse and a keyboard: the colors
/// laid over them when they are pressed, hovered or focused, and the
/// thickness of the scroll bars.
///
/// Every value the app chooses is an abstract getter: the app writes all
/// of them in `lib/src/common/theme/interaction.dart`, which `fiber create`
/// fills with the color of the brand faded. The app changes a value there,
/// and adds its own as new getters. Fiber gives the smallest size of a
/// control itself, denser than on a phone as each system asks for it, 28 on
/// macOS and 32 on Windows and Linux:
///
/// ```dart
/// final class Interaction extends FiberInteraction {
///   const Interaction();
///
///   @override
///   Color get hovered => const ThemeColor(light: Color(0x0F000000), dark: Color(0x14FFFFFF)).color;
///
///   // scrollbarThickness, pressed, focused.
///
///   double get dragThreshold => 4;
/// }
///
/// ColoredBox(color: Theme.interaction.hovered, child: row);
/// ```
abstract base class FiberInteraction extends FamilyInteraction {
  /// The interaction of the app.
  const FiberInteraction();

  /// 28 on macOS and 32 on Windows and Linux, the sizes their guidelines
  /// give a control a mouse clicks.
  @nonVirtual
  @override
  double get minTarget => platform.isApple ? 28 : 32;

  /// True: a mouse hovers over a control before it clicks it.
  @nonVirtual
  @override
  bool get hasPointer => true;
}
