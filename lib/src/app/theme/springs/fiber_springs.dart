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

import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_spring_token.dart';

/// The springs of a theme: how its widgets move, grow and fade, named by
/// their use as the motion schemes of Material 3 name them.
///
/// A style names a spring with `FiberMotionSpec.themed`, so that every
/// widget moves alike and the theme changes them all at once. Spatial
/// springs move, grow and morph, and may bounce; effect springs fade and
/// change colors, and never bounce. Fiber reads them, so each is an
/// abstract getter the app writes in `lib/src/common/theme/springs.dart`,
/// which `fiber create` fills with the springs of Material 3; `Theme` holds
/// the part as `static const Springs springs = Springs();` and gives it to
/// `FiberTheme` as `springs: springs`. A theme that gives none moves with
/// the springs `fiber create` writes:
///
/// ```dart
/// final class Springs extends FiberSprings {
///   const Springs();
///
///   @override
///   FiberSpringMotion get fastSpatial => const FiberSpringMotion(duration: Duration(milliseconds: 168), bounce: 0.1);
///
///   // The other five springs.
/// }
///
/// FiberMotionSpec.themed(FiberSpringToken.fastSpatial);
/// ```
abstract base class FiberSprings {
  /// The springs of a theme.
  const FiberSprings();

  /// A quick spring that moves a small thing, such as the thumb of a switch.
  FiberSpringMotion get fastSpatial;

  /// The spring that moves most things.
  FiberSpringMotion get defaultSpatial;

  /// A slow spring that moves a large thing, such as a sheet.
  FiberSpringMotion get slowSpatial;

  /// A quick spring for a small change of color or opacity.
  FiberSpringMotion get fastEffects;

  /// The spring for most changes of color or opacity.
  FiberSpringMotion get defaultEffects;

  /// A slow spring for a large change of color or opacity.
  FiberSpringMotion get slowEffects;

  /// The spring this theme names [token]:
  ///
  /// ```dart
  /// Theme.springs.of(FiberSpringToken.defaultEffects);
  /// ```
  FiberSpringMotion of(FiberSpringToken token) => switch (token) {
    FiberSpringToken.fastSpatial => fastSpatial,
    FiberSpringToken.defaultSpatial => defaultSpatial,
    FiberSpringToken.slowSpatial => slowSpatial,
    FiberSpringToken.fastEffects => fastEffects,
    FiberSpringToken.defaultEffects => defaultEffects,
    FiberSpringToken.slowEffects => slowEffects,
  };
}
