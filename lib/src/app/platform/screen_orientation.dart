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

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The ways the screens of a phone app may turn when the phone turns.
///
/// `App` asks the system for them on Android and iOS, the mobile
/// family, where a phone app shows upright unless told otherwise. A
/// computer or a browser has a window, not an orientation, so `Desktop`
/// and `Web` take none, and only `package:fiber_app/mobile.dart` gives it.
///
/// ```dart
/// App(router: router(), title: () => S.app.title, orientation: ScreenOrientation.any);
/// ```
enum ScreenOrientation {
  /// Upright only, the default of `App`.
  portrait(<DeviceOrientation>[DeviceOrientation.portraitUp]),

  /// Sideways only, either way, such as a game.
  landscape(<DeviceOrientation>[DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]),

  /// Every way the phone turns, such as an app made for tablets too.
  any(<DeviceOrientation>[]);

  /// What the system is asked for, where an empty list lets it decide.
  @internal
  final List<DeviceOrientation> deviceOrientations;

  const ScreenOrientation(this.deviceOrientations);
}
