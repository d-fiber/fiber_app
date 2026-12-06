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

import 'package:fiber_parity/parity.dart';
import 'package:flutter/foundation.dart';

/// What a debug build of the app shows and turns on to help its
/// developers.
///
/// Both options only act in a debug build: a release build never shows the
/// banner nor follows the providers, whatever they say. They are on by
/// default, and a screenshot or a demo taken in debug turns them off.
///
/// ```dart
/// FiberApp(
///   services: FiberServices.initialize,
///   router: router,
///   debug: const FiberDebugOptions(showCheckedModeBanner: false),
/// );
/// ```
@immutable
final class FiberDebugOptions with Parity {
  /// Whether the "debug" banner shows in the corner of a debug build.
  final bool showCheckedModeBanner;

  /// Whether `runApp` enables `ProviderDebug` in a debug build, which the
  /// provider tab of the DevTools reads. `FiberWidgetsApp` ignores it.
  final bool enableProviderDebug;

  /// The debug options of an app, each one left out on.
  const FiberDebugOptions({
    this.showCheckedModeBanner = true,
    this.enableProviderDebug = true,
  });

  @override
  void props(ParityProps props) => props
    ..value('showCheckedModeBanner', showCheckedModeBanner)
    ..value('enableProviderDebug', enableProviderDebug);
}
