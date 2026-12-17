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

import 'package:fiber_app/src/app/theme/springs/fiber_springs.dart';
import 'package:fiber_app/src/widgets/style/values/motion/fiber_motion_spec.dart';
import 'package:flutter/foundation.dart';

/// The springs of the standard theme, the values `fiber create` writes for
/// a new app: the standard motion scheme of Material 3, each spring written
/// as the time it takes to settle and its bounce.
@internal
base class StandardSprings extends FiberSprings {
  /// The springs of the standard theme.
  const StandardSprings();

  @override
  FiberSpringMotion get fastSpatial => const FiberSpringMotion(duration: Duration(milliseconds: 168), bounce: 0.1);

  @override
  FiberSpringMotion get defaultSpatial => const FiberSpringMotion(duration: Duration(milliseconds: 237), bounce: 0.1);

  @override
  FiberSpringMotion get slowSpatial => const FiberSpringMotion(duration: Duration(milliseconds: 363), bounce: 0.1);

  @override
  FiberSpringMotion get fastEffects => const FiberSpringMotion(duration: Duration(milliseconds: 102), bounce: 0);

  @override
  FiberSpringMotion get defaultEffects => const FiberSpringMotion(duration: Duration(milliseconds: 157), bounce: 0);

  @override
  FiberSpringMotion get slowEffects => const FiberSpringMotion(duration: Duration(milliseconds: 222), bounce: 0);
}
