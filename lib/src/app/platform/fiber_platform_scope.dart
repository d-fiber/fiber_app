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

import 'package:fiber_app/src/app/platform/fiber_platform.dart';
import 'package:flutter/widgets.dart';

/// Tells the widgets below which system the app behaves like.
///
/// `FiberWidgetsApp` puts one at the root, holding the system it adapts to:
/// the one it runs on, or the one a test or a preview set with
/// `debugDefaultTargetPlatformOverride`. A widget that adapts on its own,
/// such as the transition of a page, reads it here, so that it follows the
/// same system as the root, read once when the root was built.
///
/// ```dart
/// final platform = FiberPlatformScope.of(context);
/// final duration = platform == FiberPlatform.ios
///     ? const Duration(milliseconds: 500)
///     : const Duration(milliseconds: 300);
/// ```
final class FiberPlatformScope extends InheritedWidget {
  /// The system the widgets below behave like.
  final FiberPlatform platform;

  /// Makes [child] and the widgets below it behave like [platform].
  const FiberPlatformScope({
    super.key,
    required this.platform,
    required super.child,
  });

  /// The system of the nearest scope above [context], or
  /// [FiberPlatform.current] when there is none.
  static FiberPlatform of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<FiberPlatformScope>()
          ?.platform ??
      FiberPlatform.current;

  @override
  bool updateShouldNotify(FiberPlatformScope oldWidget) =>
      platform != oldWidget.platform;
}
