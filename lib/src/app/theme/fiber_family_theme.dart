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

import 'package:fiber_app/src/app/platform/fiber_platform_family.dart';
import 'package:flutter/foundation.dart';

/// Marks the `FiberTheme` of a theme library with the family of devices it
/// is made for, which the build of the widgets of the app reads to write
/// each widget for that family only: the cursor of the mouse on desktop
/// and the web, the vibrations on mobile.
///
/// Fiber marks the `FiberTheme` of each of its theme libraries; an app
/// extends one and has no need to write it.
///
/// ```dart
/// @FiberFamilyTheme(FiberPlatformFamily.mobile)
/// abstract base class FiberTheme extends FamilyTheme<FiberFonts, FiberInteraction> { ... }
/// ```
@internal
final class FiberFamilyTheme {
  /// The family the theme is made for.
  final FiberPlatformFamily family;

  /// A theme made for [family].
  const FiberFamilyTheme(this.family);
}
