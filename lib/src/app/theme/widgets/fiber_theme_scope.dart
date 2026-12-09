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

import 'package:fiber_app/src/app/theme/fiber_app_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Hands the theme `FiberApp` shows to the widgets below it, which read it
/// with the `FiberTheme.of` of their theme library.
@internal
final class FiberThemeScope extends InheritedWidget {
  /// The theme, in the mode and on the system on screen.
  final FiberAppTheme theme;

  /// Makes [theme] the one of [child] and the widgets below it.
  const FiberThemeScope({super.key, required this.theme, required super.child});

  /// The theme above [context], or null outside a `FiberApp`.
  static FiberAppTheme? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FiberThemeScope>()?.theme;

  @override
  bool updateShouldNotify(FiberThemeScope oldWidget) => !identical(theme, oldWidget.theme);
}
