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

import 'package:fiber_app/src/app/theme/change/theme_change_animation.dart';

/// The transitions of a theme: how the app moves from one look to another,
/// such as from the light mode to the dark mode.
///
/// Fiber asks for [themeChange], which it plays itself when the system
/// switches mode. The app writes it in
/// `lib/src/common/theme/transitions.dart`, the animation with its
/// duration, and adds there the transitions of its own:
///
/// ```dart
/// final class Transitions extends FiberTransitions {
///   const Transitions();
///
///   @override
///   ThemeChangeAnimation get themeChange => const ThemeChangeAnimation.circle(duration: Duration(milliseconds: 300));
/// }
/// ```
abstract base class FiberTransitions {
  /// The transitions of a theme.
  const FiberTransitions();

  /// How the app moves from the light mode to the dark mode, or back, when
  /// the system switches, and in how long.
  ThemeChangeAnimation get themeChange;
}
