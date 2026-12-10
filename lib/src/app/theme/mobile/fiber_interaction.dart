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

/// How the controls of the app answer a finger: their smallest size on
/// Android and on iOS, the colors laid over them when they are pressed,
/// hovered or focused, and the thickness of the scroll bars.
///
/// Every value is an abstract getter: the app writes all of them in
/// `lib/src/common/theme/interaction.dart`, which `fiber create` fills
/// with the sizes each system asks for, 48 on Android and 44 on iOS, and
/// the color of the brand faded. A finger does not hover, so the hovered
/// color only shows with the pointer of a tablet. The app changes a value
/// there, and adds its own as new getters:
///
/// ```dart
/// final class Interaction extends FiberInteraction {
///   const Interaction();
///
///   @override
///   double get androidTarget => 48;
///
///   @override
///   Color get pressed => brandAt(0.16);
///
///   // iosTarget, scrollbarThickness, hovered, focused.
///
///   double get swipeThreshold => 64;
/// }
///
/// SizedBox.square(dimension: Theme.interaction.minTarget, child: icon);
/// ```
abstract base class FiberInteraction extends FamilyInteraction {
  /// The interaction of the app.
  const FiberInteraction();

  /// The smallest side of a control on Android.
  double get androidTarget;

  /// The smallest side of a control on iOS.
  double get iosTarget;

  /// The smallest side of a control on the system the app runs on:
  /// [iosTarget] on iOS, [androidTarget] on Android.
  @override
  double get minTarget => platform.isApple ? iosTarget : androidTarget;

  @override
  bool get hasPointer => false;
}
